# Preview a Monopond fax status request in Perl

Build the XML payload for a SOAP v2.1 status lookup with Perl 5.16 or newer. This example runs offline, reads no credentials and sends no requests. It supplies a request builder only. There is no installable Perl SDK.

## Try the example

Run these commands from the repository root. The first command prints a request for one example message. The second prepares a lookup for a whole submission.

```sh
perl examples/status.pl
perl examples/status.pl send batch-1
prove -v t/status.t
```

The default output is

```xml
<fax:FaxStatusRequest xmlns:fax="https://api.monopond.com/fax/soap/v2.1">
  <MessageRef>example-1</MessageRef>
  <Verbosity>results</Verbosity>
</fax:FaxStatusRequest>
```

Use `message` for one destination, `send` for a single submission or `broadcast` for a group of submissions. This example accepts only ASCII letters, digits, dots, underscores and hyphens in the reference. Use an XML library when you need other characters.

## Connect an application

The outer element uses the v2.1 XML namespace. Its child elements are unqualified. A SOAP client wraps this payload in a SOAP 1.1 envelope and adds a WS-Security UsernameToken header. Keep credentials and full requests out of logs.

Ask Monopond Support for the test WSDL and test credentials before connecting. Use the [published WSDL](https://faxapi.monopond.com/api/fax/v2.1?wsdl) to review the production contract. See the [status reference](https://github.com/Monopond/fax-api/wiki/Outgoing-Fax-SOAP-API#faxstatus) for response fields and the [client directory](https://github.com/Monopond/fax-api#clients) for complete clients.
