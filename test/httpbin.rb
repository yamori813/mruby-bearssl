host = 'httpbin.org'
path = '/ip'

req = "GET #{path} HTTP/1.0\r\nHost: #{host}\r\n\r\n"

tcp_socket = TCPSocket.new host, 443

t = BearSSL.new
r = t.request(tcp_socket.fileno, host, req)
if r
  rstr = r.pack('c*')
  b = rstr.slice(rstr.index("\r\n\r\n") + 4, rstr.length)
  print b
else
  print 'BearSSL:Error'
end
