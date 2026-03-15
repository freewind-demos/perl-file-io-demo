#!/usr/bin/perl
# Perl 文件操作演示

use strict;
use warnings;

# 写入文件
open(my $fh, '>', 'output.txt') or die "Cannot open file: $!";
print $fh "Hello from Perl!\n";
print $fh "Line 2\n";
print $fh "Line 3\n";
close($fh);
print "File written successfully!\n";

# 读取整个文件
print "\n--- Read whole file ---\n";
open($fh, '<', 'output.txt') or die "Cannot open file: $!";
my $content = do { local $/; <$fh> };
print $content;
close($fh);

# 逐行读取
print "--- Read line by line ---\n";
open($fh, '<', 'output.txt') or die "Cannot open file: $!";
while (my $line = <$fh>) {
    print "Line: $line";
}
close($fh);

# 使用 foreach 读取
print "\n--- Using foreach ---\n";
open($fh, '<', 'output.txt') or die "Cannot open file: $!";
foreach my $line (<$fh>) {
    print ">> $line";
}
close($fh);

# 追加模式
print "\n--- Append mode ---\n";
open($fh, '>>', 'output.txt') or die "Cannot open file: $!";
print $fh "Appended line\n";
close($fh);
print "File appended!\n";

# 读取追加后的内容
print "\n--- After append ---\n";
open($fh, '<', 'output.txt') or die "Cannot open file: $!";
while (my $line = <$fh>) {
    print $line;
}
close($fh);

# 检查文件是否存在
print "\n--- File test ---\n";
if (-e 'output.txt') {
    print "File exists\n";
    print "Size: ", -s 'output.txt', " bytes\n";
    print "Modified: ", scalar localtime(-M 'output.txt'), " days ago\n";
}

# 读取指定行数
print "\n--- Read first 2 lines ---\n";
open($fh, '<', 'output.txt') or die "Cannot open file: $!";
my $count = 0;
while (my $line = <$fh>) {
    last if ++$count > 2;
    print $line;
}
close($fh);

# 清理
unlink('output.txt');
print "\nTemp file cleaned up!\n";
