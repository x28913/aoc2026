# Advent of Code 2026
My naive try at AoC2026

## Day 1
Day 1 turned out to be trivial and honestly I've been overthinking this too much.
For the first 30 minutes I was literally thinking about some clever trick. Maybe there's one, idk, yet I'm happy with my solution

## Day 2
I spent significantly more time on it, and I still hadn't solved it. I started moving towards the idea that I need to turn this 'pattern' that we are given into a ring array (buffer?) and count the sum of distances in a loop.
I ended up with nested loops, and after some more effort - it worked. And then I finally saw the second part... "Rearrange"?

It became obvious that my solution with two loops is brute-force, and there must be another way to calculate distances.

I realized that the most important concent (at least for part one) is 'distance = pos1 - pos0'.

Spent even more hours debugging part 2... But it worked! Though ugly it is. I will spend some more time optimizing part 2, but it's done.

A little cleanup, got rid of the 'if == 0 then 6' statement. I will not optimize it any further, I kind of like it.
