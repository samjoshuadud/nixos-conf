{ config, pkgs, ... }:
{
  home.packages = with pkgs; [ neomutt isync pass ];

  programs.gpg.enable = true;

  services.gpg-agent = {
    enable = true;
    pinentry.package = pkgs.pinentry-qt;
    defaultCacheTtl = 28800;
    maxCacheTtl = 28800;
  };

  home.activation.mailDir = config.lib.dag.entryAfter [ "writeBoundary" ] ''
    mkdir -p "$HOME/Mail/gmail"
  '';

  home.file.".mbsyncrc".text = ''
    IMAPAccount gmail
    Host imap.gmail.com
    Port 993
    TLSType IMAPS
    AuthMechs LOGIN
    UserCmd "pass show mail/gmail/user"
    PassCmd "pass show mail/gmail/app-password"

    IMAPStore gmail-remote
    Account gmail

    MaildirStore gmail-local
    Path ~/Mail/gmail/
    Inbox ~/Mail/gmail/Inbox
    SubFolders Verbatim

    Channel gmail
    Far :gmail-remote:
    Near :gmail-local:
    Patterns "INBOX" "[Gmail]/Sent Mail"
    Sync Pull
    Create Near
    Remove None
    Expunge None
    MaxMessages 5000
    ExpireUnread yes
    SyncState *
  '';

  xdg.configFile."neomutt/neomuttrc".text = ''
    set mbox_type = Maildir
    set folder = "~/Mail/gmail"
    set spoolfile = "+Inbox"
    set record = ""
    set postponed = ""
    mailboxes "+Inbox" "+[Gmail]/Sent Mail"

    set sendmail = "${pkgs.coreutils}/bin/false"
    bind index,pager m noop
    bind index,pager r noop
    bind index,pager f noop
    bind index,pager L noop
    bind index,pager R noop

    set sort = reverse-date
    set date_format = "%b %d %H:%M"
    set index_format = "%Z %D  %-20.20F  %s"
    set sidebar_visible = yes
    set sidebar_width = 24
    set mail_check_stats = yes
    set pager_index_lines = 8
    set pager_stop = yes
    set markers = no
    set mime_forward = yes
    auto_view text/html
    alternative_order text/plain text/html
    set mailcap_path = "~/.config/neomutt/mailcap"

    bind index,pager B sidebar-toggle-visible
    bind index,pager \Cj sidebar-next
    bind index,pager \Ck sidebar-prev
    bind index,pager \Co sidebar-open
    bind index j next-entry
    bind index k previous-entry
    bind index g noop
    bind index gg first-entry
    bind index G last-entry
    bind pager j next-line
    bind pager k previous-line
    macro index,pager S "<shell-escape>mbsync gmail<enter>" "sync mail now"
  '';

  xdg.configFile."neomutt/mailcap".text = ''
    text/html; ${pkgs.w3m}/bin/w3m -I %{charset} -T text/html -dump; copiousoutput
  '';

  systemd.user.services.mbsync = {
    Unit.Description = "Download mail with mbsync";
    Service = {
      Type = "oneshot";
      ExecStart = "${pkgs.isync}/bin/mbsync gmail";
      Environment = "PATH=${pkgs.lib.makeBinPath [ pkgs.pass pkgs.gnupg pkgs.coreutils ]}";
    };
  };

  systemd.user.timers.mbsync = {
    Unit.Description = "Download mail every 5 minutes";
    Timer = {
      OnBootSec = "2m";
      OnUnitActiveSec = "5m";
    };
    Install.WantedBy = [ "timers.target" ];
  };
}
