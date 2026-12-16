#ifndef SEEDH_SERVICES_H
#define SEEDH_SERVICES_H
unsigned input(void);
void output(unsigned c);
void data_at(unsigned offset,unsigned value);
void diagnostic(unsigned line,char *message);
void stop(void);
unsigned pp_open(char *path,unsigned quoted);
void pp_close(void);
#endif
