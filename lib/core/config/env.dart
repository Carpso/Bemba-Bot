class Env {
  Env._();

  static String get supabaseUrl =>
      'https://xdzwwzsvzvjuvjgmoykn.supabase.co';

  static String get supabaseAnonKey =>
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Inhkend3enN2enZqdXZqZ21veWtuIiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODM4NzE5NjAsImV4cCI6MjA5OTQ0Nzk2MH0.jRBlFsJSmCfHXbtptN-aj31mLbdiZnwFUTGwr3vz5tI';

  static bool get isPremiumEnabled => true;

  static int get freeDailyLimit => 20;

  static int get trialDurationDays => 7;
}
