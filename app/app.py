from flask import Flask, render_template, request, redirect

app = Flask(__name__)

workouts = []


@app.route("/", methods=["GET", "POST"])
def index():
    if request.method == "POST":
        workout = request.form.get("workout")
        duration = request.form.get("duration")
        workouts.append({
            "workout": workout,
            "duration": duration
        })
        return redirect("/")

    return render_template("index.html", workouts=workouts)


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8000)
