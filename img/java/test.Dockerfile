ARG IMAGE
FROM ${IMAGE}
# bob: javac -d bin -cp "lib/*" src/*; java -cp "bin:lib/*" App (in /demo, source in src/App.java)
RUN printf '%s\n' 'import com.google.gson.Gson;' \
    'public class App { public static void main(String[] a) { System.out.print(new Gson().toJson(new int[]{1, 2})); } }' > src/App.java \
    && javac -d bin -cp "lib/*" src/*; test "$(java -cp "bin:lib/*" App)" = '[1,2]'
