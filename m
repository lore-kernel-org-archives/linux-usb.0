Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797702947;
	b=WDk6hgcCJG6EVMaboQYy+g1qpj3f/NcvGwlyEyqjvjgMkhURwfIuct3EwNDG8LZKr9sc
	 5baDr6vcbK8xdKQmta3Iyq/gMPAXfocJ0P2AjmNWdbDGXIgAN82wDDEaD5Oi2iehFlmWP
	 efav04ivPPEtwFLLRpCvRyVC8Bc4Im+QqkEiTKk4YKxZesIXD2QxxaUzooARhFDZzqkWx
	 JaaMb+MtghUhIBPGxT+ynVJn9y4+cGLiKnYnxfFW3lQlrQCZ8wM/cXO8xgZflmEJb2LS0
	 DHtjM03GNUbOsIwdTJUcVC+IChbgD3WbNQS03SkDiz3xNe3byqiXibh6+z9qn7xddEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797702947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=wIKuRr0jawPWWPCYjrd1zG6hTb8LXA13qOpsSjeIbaY=;
	b=bW/aYNyGlAiAUpsxwBFCwyifpYsNx/mesUMTaZhEaIMl4nxlRtkV0GqXdDVptFQ1EjXV
	 w12wDLTXQdi4KGz9XFBTXXTG3xaSQ5gbxfA9LsveW42h+pNjjtqCUpzyeNuX7oBZCpGZ6
	 J0eY4hgfIPEQmiBIQpQYlaIaGFipYPakJIwiW95OWh8zZx2jS6AKtvmP0G6ilL5Ufefjm
	 Nj4Ke7xB7EyIisq/0maysdc+qcgXMetUyfMLCl+UpyjDZCWMF3mw7mvRuLct7s34vwent
	 k/bXD9nmj1nf/+voPNWEZd6tK3DqQZBLEXXCF+90fuXFU0hmUAy8ujmEMAOcHLTOcsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GAkmGt9j;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E24D7606A332
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 17:55:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E24D7606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GAkmGt9j
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8f22cb83019so750341b3a.0
        for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 09:55:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797702946; x=1798307746; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wIKuRr0jawPWWPCYjrd1zG6hTb8LXA13qOpsSjeIbaY=;
        b=GAkmGt9jJ/OCKoomxIUxTS0xuj4jPseAtUjDRUHBOuURopFNzm8+6Gy2s3RwXKMd7J
         my6LaE/70pDeahEkN1iWwQW9SHS8Aze433myVOlehQK7M6FjZnFHFXLUDC474fk/9HLt
         OL7P1alYpCdwuoMhgW3vLkF/3zRu521eUvDVeqSpQJMiZXmeT80nBRjhOJlSWtSqBHeB
         V/Erb1W7r9xUg7grDZHu5+IORT332XH/rzJScTIcV/tQIWKE4QJekkaJMFlVPQe+bprE
         K6/p+e39GQqs9Gkd8rGKqmtUGOUJhAIAf8gPUm3AQerImWQ3KUrfiK/dYzZtQCFoGhPC
         g+vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797702946; x=1798307746;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wIKuRr0jawPWWPCYjrd1zG6hTb8LXA13qOpsSjeIbaY=;
        b=h8SIQabvup9CrnwvI6esXNt9krMvzj4mSKc8hYmyYyhzMpAftll/nvEvN/3Rnhd2L/
         k2sJxR3IaEFKt+ZjpZ59GMPQg9ap5OLDM/JVtcm1Mw9yGiFNPso4448CkYWUbKquKW9Q
         A1Kv6pmwDwVvphRJhGn7oNlLpyfrvjgox6WGf14B17k9cGxIOLMgq2V+GSjX7HjBM/UL
         5a/ixZ2TV+jdmHU1fmxXpgdA+zPFVIkHdlLsKomNo1w0tkNAcoPO01Vc/4wTozEE2gb0
         qnP4Yn6zX9aBntFRoxiTzOS1hNisANohXu54eJgN55zeefxLZQqpvWSlpHVFYRr2qYYt
         6fBg==
X-Forwarded-Encrypted: i=1; AL+hErE0iZXsWRmcXVGWjFQRkPkymvIfoO3XNi5iYltDlFulrRrb/CCjqydr+uHRfm8R9HQNo8iSxrJdUsI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFy7PC6x3mmn03wcm5VoaHG01eO77AFjACnLhS9XnUxrwfTldUL
	MoZB5YcCrr5ICkFIq3r0FDqUHmt1mX2vYlG+FQO6/N9ckSuPmsSEvBQKbR3cC/oI
X-Gm-Gg: AZFdTZcnxQ26Op6khe0gbucrBFPm2r/XuPWW9X790m7DD9rsTRc3/7aMsA9mYx7+njj
	9IvYb039qafNhbVHMJziX2t0MVV+orA3Q7tftrd1+XmmLojZLtrQaUjE8eq1o2BBy6dES3GV3Fc
	ZcuOwrM+++BuOfmYer2tCw9IYHtKc71rLs8FrerQxNALNmi4h+EnNIZc3G6JOlwhge70wNE3Jns
	rsv521GiOHxx77fAAH5icTyWLgiPCTNhX0mRomdp53cGdIyL9MGEUJ8Tc1odV9i6LqT/wkoOCDt
	lpXXXZAhE+1nWRAhQrDWtj2176sIDMW1wiG1zUMmgfBul6mucysTPFmvpoXivGjrk+ZizDiGsxw
	KR+JDJ18dbY3v5PVEG6g5n1w7LHqZpA1xKbxQls1kS39Oa+sUkuAE16E6CPTl3+tbFGfy65wgGr
	F5RcZN+FUYpwQOWZx7z2Ly3BuKinWjrYzZjpJgyM3Q2PHB1DNwJM2e9t/Lov1YEu0zVvS4GX5A4
	SAvfE5r9PLTC7W8NmGn5jCrLBGzS2U/7f1amI0R1QtlzvHz9F4eTICmx6dzgdvNWX5e9M7ENcBq
	+v+7qqBBx/xZa6nmvh8Vmx6/4nKNdyav5X5y1PFOqLfHP4p0Oayy
X-Received: by 2002:a05:6a00:400a:b0:874:705d:f63e with SMTP id d2e1a72fcca58-8f2460dc489mr1711363b3a.32.1797702946191;
        Sat, 19 Dec 2026 09:55:46 -0800 (PST)
Received: from [127.0.1.1] ([155.69.199.57])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm1658134b3a.10.2026.12.19.09.55.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:55:45 -0800 (PST)
From: Kaixuan Li <kaixuanli0131@gmail.com>
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] USB: serial: ftdi_sio: fix memory corruption with zero max
 packet size
Date: Sun, 20 Dec 2026 01:55:43 +0800
Message-ID: <179770294335.4150581.8754083128200359473@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

ftdi_set_max_packet_size() replaces a wMaxPacketSize of zero with 64,
then sets priv->max_packet_size to usb_endpoint_maxp() of the last
endpoint. For a high-speed interrupt or isochronous endpoint,
wMaxPacketSize may have only the additional-transaction bits set, for
example 0x0800. Because the raw value is non-zero, it is not replaced,
even though usb_endpoint_maxp() returns 0.

The driver then uses a max_packet_size of 0 as a loop step:

 - For SIO devices, ftdi_prepare_write_buffer() computes a length of
   min(size - i, 0) - 1 = -1, and kfifo_out() copies the whole write
   fifo into the bulk-out buffer, writing tty data past its end.
 - ftdi_process_read_urb() does not advance and loops indefinitely in
   URB completion on the first non-empty bulk-in transfer.

A device can present both such an endpoint descriptor and a bcdDevice
below 0x200 to select SIO.

Check usb_endpoint_maxp() instead of the raw wMaxPacketSize field so
that such endpoints also get the default of 64.

Found by a static analysis tool; the patch was written with an AI
coding assistant. Both the slab out-of-bounds write and the hang were
reproduced with KASAN by emulating an SIO device with raw-gadget and
dummy_hcd, and neither occurs with this change applied.

Fixes: abb621844f6a ("usb: ch9: make usb_endpoint_maxp() return only packet size")
Cc: stable@vger.kernel.org
Signed-off-by: Kaixuan Li <kaixuanli0131@gmail.com>

---
Found by Facet, a static analysis tool we are developing. Claude wrote
the patch, and I reviewed and tested it. I do not have an SIO device,
so I emulated one with raw-gadget on dummy_hcd at high speed
(0403:6001, bcdDevice 0x0100, last endpoint interrupt-in with
wMaxPacketSize 0x0800) on v7.3.9 x86_64 with KASAN, built with clang
21:

With the stock driver, writing 2048 bytes to ttyUSB0 as a user in the
dialout group triggers a KASAN slab-out-of-bounds write of size 2048
in __kfifo_out() into a 256-byte buffer, and 64 bytes sent by the
device on bulk-in with the port open leave the CPU stuck in
ftdi_process_read_urb(), called from dummy_timer(), until RCU stall
reports appear and the VM has to be killed. With the patch, the driver
logs "Overriding wMaxPacketSize on endpoint 3" and neither problem
occurs.

ftdi_sio.c and drivers/usb/core/config.c in v7.3.9 are identical to
current mainline. I did not check whether xHCI accepts such an
endpoint, but dummy_hcd does.

I can send the reproducer if it is useful.
---
 drivers/usb/serial/ftdi_sio.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/serial/ftdi_sio.c b/drivers/usb/serial/ftdi_sio.c
index c6ffa23..179c0db 100644
--- a/drivers/usb/serial/ftdi_sio.c
+++ b/drivers/usb/serial/ftdi_sio.c
@@ -1608,7 +1608,7 @@ static void ftdi_set_max_packet_size(struct usb_serial_port *port)
 	 */
 	for (i = 0; i < num_endpoints; i++) {
 		ep_desc = &interface->cur_altsetting->endpoint[i].desc;
-		if (!ep_desc->wMaxPacketSize) {
+		if (!usb_endpoint_maxp(ep_desc)) {
 			ep_desc->wMaxPacketSize = cpu_to_le16(0x40);
 			dev_warn(&port->dev, "Overriding wMaxPacketSize on endpoint %d\n",
 					usb_endpoint_num(ep_desc));
