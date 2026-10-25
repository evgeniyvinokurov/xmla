from bottle import default_app, run

import codes.xmla.router


if __name__ == '__main__':
    run(host='0.0.0.0', port=8080, debug=True)

# Линия для запуска через WSGI-серверы (Gunicorn)

app = default_app()

#for docker
# run(host='0.0.0.0', port=8000, debug=True, reloader=True)
