{ ... }:
{
  programs.khal = {
    settings = {
      default = {
        highlight_event_days = true;
        timedelta = "7d";
      };
      highlight_days = {
        method = "fg";
      };
      view = {
        min_calendar_display = 2;
      };
    };
  };
}
