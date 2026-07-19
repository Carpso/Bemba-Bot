alter table chatbot_logs drop constraint if exists chatbot_logs_method_check;
alter table chatbot_logs add constraint chatbot_logs_method_check
  check (method in ('rule', 'translation', 'dictionary', 'llm'));

create index if not exists idx_suggestions_source on dictionary_suggestions(source);
