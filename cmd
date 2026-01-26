extraire fichiers BigData (celene)
xterm
/tp/gdt/load_vm.save.sh
open virtualbox -> debian-8.7.2
hadoop_format
ln -s /media/sf_home/BigData   .

~
cd modulesfiles
module switch java/1.7
module unload java/1.7

~/modulesfiles
cd hadoop
emacs 2.7.2.local

~
emacs .bashrc

~
cd software/haddop/2.7.2/etc/haddop.local
emacs core-site.xml
emacs hdfs-site.xml
emacs yarn-site.xml
emacs hadoop-env.sh

~
ls /media/sf_home/

~
ln -s /media/sf_home/BigData .
cd BigData

~
hdfs namemode -format
start-dfs.sh
start-yarn.sh
jps

~
hdfs dfs -mkdir -p /user/toto
hdfs dfs -mkdir /user/tata
hdfs dfs -ls /
emacs essai.txt
hdfs dfs -put essai.txt /user/toto/essai1.txt
hdfs dfs -cat /user/toto/essai1.txt
hdfs dfs -get /user/toto/essai1.txt essai2.txt

~
hadoop_format
hdfs dfsadmin -report

---------TP2-----------
~/BigData/programs-hadoop
export MYJARS=~/lib/hadoop-common-2.7.2.jar:~/lib/hadoop-mapreduce-client-core-2.7.2.jar:~/lib/
hadoop-hdfs-2.7.2.jar:~/lib/giraph-1.3.0-SNAPSHOT-for-hadoop-2.7.2-jar-with-dependencies.jar

javac -cp $MYJARS WCount*.java

jar cf toto.jar *.class

hadoop jar toto.jar WCountHadoop gutenberg test1

hdfs dfs -cat test1/part*

rm*.jar
jmake WCountHaddop
hadoop jar WCountHadoop.jar WCountHadoop gutenberg testé


-----arbre-----------
verifier le resultat
hdfs dfs -cat  ArbresParEspece-out/p*
hdfs dfs -cat  HauteurMoyenneEspece-out/p*



