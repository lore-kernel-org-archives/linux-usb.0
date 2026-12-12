Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797074478;
	b=FxQ3Ny2AaudZTyI6M5UiKceNHzHHCxqLk/vSxehkkhAGznzweRxnElWOSfD46OGFSBZq
	 OefoojXxRJAkAbugbrVoq+RuEmQE0+3AiwZt1d0ioofmmEi7x4MbY6MFkZO7RPgZ+gjBh
	 /hRhC926QGicUpprZ6zJZhRpKmyFDeq84anAqC52RoKoz8xryj0QJF230vFxIwmnZlb+y
	 dyworoo+l47tdchRacEAuF90tm6mqkKOZbay32/ikMMYfILdqVSNz5SWIMIi92vsucXyb
	 kQx6IUKz3pny8K/Ik7v74eiq/ERmlNjqkrNXXzE431+aWzEGBpJDobphXtUo74uaKLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=djkj/XxoSGAJUI3INmmzCdrGE3yQO+x//y4yVuoRTRQ=;
	b=Cnwlv0syDvUaidLp0SyGznWrBuydF2gm7qwpyiQ8sPox8H6rIAGNJl5iywz4BNjsX+g7
	 /XvvqosVJbu0TNOXpwAkhS1icESbYROGGKuHg5kfQE+uhHdZCILB6sNdNCxMnOSGBrRNp
	 jgkpsbAhlYGXadimijGLmFtWDHeXzWAuy9jk4sKkYlp0TToWFYaOac38iQnJGu76F8kZb
	 AAxEVI4Fm8sxipcMnSNK22s0Eiw0ulO2dhzh2GVrVw8FacsIk5EmjY1ZN5Pr3A8ug7r9m
	 crHouqYQ7YBrED+RnRgd1k6gqZABx849pY+UvK1gm5grNx6UPDSeaFCLxowxieT3NOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Gi4/hje6";
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6237606A682
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 11:21:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6237606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gi4/hje6
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38190551625so2665606eec.1
        for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 03:21:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797074477; x=1797679277; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=djkj/XxoSGAJUI3INmmzCdrGE3yQO+x//y4yVuoRTRQ=;
        b=Gi4/hje6RRc5o4AlmtQG2Y7ZJ1tidFY2CKDpGWu16tLaC8DYyNhA7+MtILmNIvVtHZ
         tINd7TDeL0hN0NYsxbjPlsCqV3z/AAqQNeor7sj7IdIJ1/u7C9FREkXQcGAcPcxLoMs2
         PA3slvbjMuF0pxMZ7mDHQbDCdTOQ3NU8Sd4KcJhN3l1nl72NgvJoaLPNlq1Zd5zslK5+
         kmNyuKzEOu+P8q5pDvDJeI55fiF4lG8mvFcG+Bslha9wMHslPf0bOzkHXVL0r7vlIz4B
         3MdLSEwIZFeLrIfrLGoe7xMWAzU4iqhEjgnYXlA1IHiksQtxbsM4AN/alxsk47rIuEok
         Uu2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797074477; x=1797679277;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=djkj/XxoSGAJUI3INmmzCdrGE3yQO+x//y4yVuoRTRQ=;
        b=Lz6MGaa0/YSnOZUckPRUa2I+ByBwUXQFQOKsIULqTRI+DNe+Kv/qFkHOr0IBYaKGWp
         brVIRkf5NTkJbWxPqHm344Ulxat/B/xvG7OkWw14ar4DQkUluPXmzeddsryGviPyEu7Y
         DKgMnrUvPncY90vYRtb7UpQ3p+/vN2rkjsY+sAnxH8h/5CVCgqNKZ1qGC+aEQQTvCZ6j
         e9W/ngH2YLRn+vQqK5155R5VO3v6fYrot1U+3w1vyR5dtzP3jF5jCb20hW5HtQOIGMD/
         lq7f9RA5BxoclSgvtiBgdXhDkAc7Ai/ohFKAbcajEsQxZF8U1xj8SB88B5vZ4t5HMaq/
         kHKg==
X-Forwarded-Encrypted: i=1; AL+hErHsZx1CrAL2PGao0W6FLvK+tiD8xMQFOEecGPtCo4/wB77Bf1wT1YbEgZTRBi4b49CpOH+U9+GSaVI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTpfyKwgqOqGb2kS6BG//j+Jm8X1cUchJ05VHFwqhd4AJX+apJ
	rCi0YYMTIks91R4OvNvAeQLzVALPWr6swwxF8EEsLqEwp/QWsF89tb+G
X-Gm-Gg: AZFdTZcZotRBalSfv9raWlvgPHX0hO7t0fh0p+c8F5JWnm+i7MxVx94qGTN4RuIQsff
	aYm1ethcFl6baauQXJnG47fh8nhbqr0kz7//G4AYytBuwPp4qKtGMjEfj46FJ/vRLlUUiB2DJ2M
	syYIsGyAn9XAg3V40sE/zbvxYKmuQjatVFa9rTg3QztoFTjhUqfLw/uLhsdmU1LOtE7Da0mZwz7
	lkG2aYEdWwLlLHygb8u7/x1uQDNETxki/Pn4oGxfSu0n+XyizmYELlwXQ9hdZ1SbyZ2TO4f2Dqo
	vuFVO2hnrFreOWyp9fYZCVkD1qVZsuERRrKZOjlgXwgVomrZlfAdUPijxC1ZZMgo+uevPjHwfAy
	mJBP17JTz8UGdApf85wTUe0nyXncacD/fUcZFUuNMQG81GaD5HM0lww3kXT19IQbUa7AH2TSh7c
	OgIJDRIpNGewQHtPQg0Ccb9Zkep+GV6VSgeyp1TNKk+Jsw7JAHDV741c2dtlCWLet7YBojZEI7A
	f34jUj6aFVOwirj2H1HIYleJ3malGKmtEofmfX5c9rVnPAaSEGNqGN8zVJGMM1M8wgIDD8JaJDa
	MP7iudk6uOt282WtqvEArZxm/JZw+gBEAevQl0TVAOxti31TS1icpKsnls6m
X-Received: by 2002:a05:7300:6ca6:b0:386:e571:4bb4 with SMTP id 5a478bee46e88-389f6394ac6mr1704736eec.13.1797074476835;
        Sat, 12 Dec 2026 03:21:16 -0800 (PST)
Received: from [192.168.0.108] ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f6a2sm6098077eec.9.2026.12.12.03.21.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:21:16 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Sat, 12 Dec 2026 08:21:05 -0300
Subject: [PATCH v4 1/2] usb: gadget: u_serial: Publish the console only
 under port_lock
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-u-serial-console-dequeue-v4-1-c338d10433ad@gmail.com>
References: <20261212-u-serial-console-dequeue-v4-0-c338d10433ad@gmail.com>
In-Reply-To: <20261212-u-serial-console-dequeue-v4-0-c338d10433ad@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Neill Kapron <nkapron@google.com>
Cc: Krystian Kaniewski <krystianmkaniewski@gmail.com>, 
 Brian Ellis <brianellis@gotenna.com>, Ai Chao <aichao@kylinos.cn>, 
 Mehmet Fide <mehmet.fide@screeningeagle.com>, 
 =?utf-8?q?Micha=C5=82_Miros=C5=82aw?= <mirq-linux@rere.qmqm.pl>, 
 Prashanth K <prashanth.k@oss.qualcomm.com>, linux-usb@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797074469; l=1827;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=L/bkvurGDDpjGfaxGUaFF551ftLRTSgZevGK8JNB1jM=;
 b=eMageArn7S0dxtaYYbBiDM1LzHjzW00x+TmPcMCxq7CrmNryupbNHQ/NJ1M7TLWsAyYd0snE4
 wv95BrWFbqvBQKsU9IRQ8nOjpx9hzAgesLAz3jlD+S5070qocEQgDpA
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=

gserial_connect() and gserial_disconnect() find the console through
port->console under port_lock, but gs_console_init() sets it before
taking the lock, and gs_console_exit() clears it after dropping it.
A host connect while the console is being turned on through configfs
can then connect it twice, leaking the first request. While it is
being turned off, a connect can attach a request to the console being
freed and schedule its work after cancel_work_sync().

Set and clear port->console under port_lock, together with connecting
and disconnecting the console.

Fixes: d7cb8fb7aa7d ("usb: gadget: u_serial: allow more console gadget ports")
Cc: stable@vger.kernel.org
Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
 drivers/usb/gadget/function/u_serial.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/gadget/function/u_serial.c b/drivers/usb/gadget/function/u_serial.c
index ff912c29d6be..3f85dfb43e43 100644
--- a/drivers/usb/gadget/function/u_serial.c
+++ b/drivers/usb/gadget/function/u_serial.c
@@ -1187,10 +1187,10 @@ static int gs_console_init(struct gs_port *port)
 		return err;
 	}
 
-	port->console = cons;
 	register_console(&cons->console);
 
 	spin_lock_irq(&port->port_lock);
+	port->console = cons;
 	if (port->port_usb)
 		gs_console_connect(port);
 	spin_unlock_irq(&port->port_lock);
@@ -1210,12 +1210,12 @@ static void gs_console_exit(struct gs_port *port)
 	spin_lock_irq(&port->port_lock);
 	if (cons->req)
 		gs_console_disconnect(port);
+	port->console = NULL;
 	spin_unlock_irq(&port->port_lock);
 
 	cancel_work_sync(&cons->work);
 	kfifo_free(&cons->buf);
 	kfree(cons);
-	port->console = NULL;
 }
 
 ssize_t gserial_set_console(unsigned char port_num, const char *page, size_t count)

-- 
2.56.1

