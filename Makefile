# **************************************************************************** #
#                                                                              #
#                                                         :::      ::::::::    #
#    Makefile                                           :+:      :+:    :+:    #
#                                                     +:+ +:+         +:+      #
#    By: mawelsch <mawelsch@student.42heilbronn.    +#+  +:+       +#+         #
#                                                 +#+#+#+#+#+   +#+            #
#    Created: 2025/10/16 18:22:02 by mawelsch          #+#    #+#              #
#    Updated: 2025/10/16 21:08:28 by mawelsch         ###   ########.fr        #
#                                                                              #
# **************************************************************************** #

CC = cc

CFLAGS = -Wall -Werror -Wextra -c

NAME = libftprintf.a

CFILES = ft_hex_flags.c ft_non-hex_flags.c ft_printf.c

OFILES = $(CFILES:.c=.o)

LIBFT_OFILES = ft_bzero.o ft_isdigit.o ft_memmove.o ft_strlcpy.o ft_strlcat.o \
ft_tolower.o ft_isalnum.o ft_isprint.o ft_memset.o ft_strlen.o \
ft_toupper.o ft_isalpha.o ft_memchr.o ft_strchr.o ft_strncmp.o \
ft_isascii.o ft_memcpy.o ft_strlcat.o ft_strrch.o ft_memcmp.o \
ft_strnstr.o ft_atoi.o ft_calloc.o ft_strdup.o ft_substr.o \
ft_strjoin.o ft_strtrim.o ft_split.o ft_itoa.o ft_strmapi.o \
ft_putchar_fd.o ft_putstr_fd.o ft_putendl_fd.o ft_putnbr_fd.o ft_striteri.o \
ft_lstnew_bonus.o ft_lstadd_front_bonus.o ft_lstsize_bonus.o \
ft_lstlast_bonus.o ft_lstadd_back_bonus.o ft_lstdelone_bonus.o \
ft_lstclear_bonus.o ft_lstiter_bonus.o ft_lstmap_bonus.o \
ft_uitoa.o

.PHONY: all clean fclean re

all: $(NAME) clean

$(NAME): $(OFILES)
	(cd libft && make)
	ar x ./libft/libft.a
	ar rcs $(NAME) $(OFILES) $(LIBFT_OFILES)

clean:
	rm -f $(OFILES) $(LIBFT_OFILES)

fclean: clean
	rm -f $(NAME)

re: fclean all