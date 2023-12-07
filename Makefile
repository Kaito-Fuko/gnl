NAME = get_next_line.a

CC = cc
CFLAGS = -Wall -Werror -Wextra
RM = rm -f
AR = ar rcs
FILES = get_next_line.c get_next_line_utils.c
FILESBONUS = get_next_line_bonus.c get_next_line_utils_bonus.c

OFILES = $(FILES:.c=.o)
OFILESBONUS = $(FILESBONUS:.c=.o)

all : $(NAME)
	
%.o : %.c
	$(CC) $(CFLAGS) -o $@  -c $<

$(NAME) : $(OFILES)
	$(AR) $(NAME) $(OFILES)

clean :
	$(RM) $(OFILES)

bonus : $(OFILESBONUS) all
	$(AR) $(NAME) $(OFILESBONUS)

bclean : fclean
	$(RM) $(OFILESBONUS)

fclean : clean
	$(RM) $(NAME)

re : fclean all

.PHONY : all clean fclean re