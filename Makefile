CC = cc
CFLAGS = -Wall -Wextra -Werror
NAME = libftprintf.a
ARFLAGS = rcs
SRCS = ft_printf.c ft_putadrs.c ft_putchar.c ft_puthex.c ft_putnbr.c ft_putstr.c ft_putunbr.c


OBJS = $(SRCS:.c=.o)


all: $(NAME)

%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@
	
$(NAME): $(OBJS)
	ar $(ARFLAGS) $@ $(OBJS) 

clean:
	rm -rf ${OBJS}

fclean: clean
	rm -rf ${NAME}

re: fclean all

.PHONY: all clean fclean re
