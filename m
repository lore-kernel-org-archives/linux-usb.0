Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797064035;
	b=P+0kP8je+J+/HOQOnLLT3ZMtVjsjm8uzxOww7SEib82FNf/L2VpBR7YqBRDqWo05uzPh
	 vZ+rGfL8HoUzy6G5wRdtQOKZ1H8QYShZ6ukdXLnBn4rcqusxkZA5w/6irBnyGUjMF4akk
	 vsEhdOwSoni5HMkI2xSNVjY3K94ZkVmSfkde8OxXOkh6vO8/p3Qt4BF1DNyn8UeRqxF2d
	 mtRDhnwFSKNmxNXNfnGbqFMPJNGZ2un3WkJKZ7/8qMTvMSz+9eQvTn8brgwwthEy/ObOF
	 CGLFZeV7cQMvKd05UzzUPe0YkT3WvJ+KdYTHFuEsI+roROisvO8caK4BE02XEo5Rkwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797064035;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=0OLdXy1BL6RT3S9m5TPz4QiaoGCd+jiPF1bBg8R67ME=;
	b=sMWLLLpvPqNoEFVvSZV8NyE/UReVpMKhXQAnOCT1PLTI/+ktZqyQxeKZ3hihYupgFuVB
	 OzdFYRbL6dlZpiYDWh8FN44RrSqGS1Mtknx0ujI/btLLrUqbzJvRpTX7qfJvs+2TV2bZM
	 15BVLdm6ohfEUmfSztl+ZYHOew1qfUWOSuzGadaOWHeWPsKo+d2RKJARHYk1UUXKl1slN
	 aDArsyTR0ZkFt2iqYBxZT74kKSXs+IVaVe32j8/4ivSbf6tRRNv6QZvC7jNCiWwgv7B3y
	 zHXTz2sCSKsfYH9uUp9WxzWHIhv9ExW++vEGwwEOt/4fSDJQAzn5P+UlNQVBCcVfbFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=Kcu18XQp;
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D111606A325
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 08:27:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D111606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=Kcu18XQp
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id A706B3F60F
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 08:27:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797064032;
	bh=0OLdXy1BL6RT3S9m5TPz4QiaoGCd+jiPF1bBg8R67ME=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
	b=Kcu18XQpo+3vXyZbDDYle5qpwcC9BzHHFTZaDLrmNS0/U+4qrLcgw8EvS4goWx7R+
	 dxxPQaVIl76aWYGG51wsJ3ctxcl8BsbYbi5tSvlOVosxTbNQ0JBXxJz8vS6Ikbq3YH
	 XZC27WTWGCvofCn/lMOiGwI4aOlEyfSwoLyGmQAbLwPWuwr7a/5I8F+3Jjxl+1a/To
	 RYg2yK2I2ii7dfaKCKaQeEYi6YeLPLgz/DR7oOkMMlsytfx5cw97M+38lpo6y+51GZ
	 f9gGxbdNKAgCLk6iubTo6DQSxMZBTatWDcRC47ip2DmfSn6jmLzxOCV7iJth8uZVmQ
	 PxYXOoi9bZsiKmNsay3qFqiCjXSWkqq94n+lU8HsjuoGqssDZ4/LA9KG7VTfr+KL2j
	 WIOHq19Sm1eP3hrYiDOpoqMDUA+ovV/5exJei7+BbfSmhxLRehAyT6ciWwiE9OpKFk
	 xeHj3PXWrmbpUtpMb1Ac7hfaC4KfPhCS3xCmqclUtlFMYDv++AxEWi1dMz31CtrvD7
	 wbd97fV9GmZ/CefBPgaTbbhK1D2o8ISFlXRIlDgqFuhK+F78IWZFRTe/fQUljkaHVK
	 gy6FFnRQW4rxwkZnk/kifeFPOTcZkw/ZrKt9jW+DcHSpGCzrDPQzB2AiBH14+isgNe
	 wi4vwS+6VatYhYIZauXrjnco=
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b58410c467so2117627a91.1
        for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 00:27:12 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797064031; x=1797668831;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0OLdXy1BL6RT3S9m5TPz4QiaoGCd+jiPF1bBg8R67ME=;
        b=Kmy7T1VfMxzo/hI/0fy81AIc8nv1CzDW8zZu07fY2R8uF6M4ol41vKDelSAspGqYcc
         HDyOmP32tA1xY29gnd9hs4Euy+/3o9T0Wrr80Qh2JAMSTGxi5X/D1O7PDa10fNUIU8q3
         8Ol6SXgYfKqig0nQGyM3ccKAWSXPGMk4PUCLwOP+nOnXk6XOCtXd141QsG3q3fAuTmlY
         8szBnuVVOz3wD0JHsbnxMd6H2YMLuz466oNn+OIRYAMukiNszZIb33iWkiRTAX7BJrBq
         O5NF0PPHwU1oV0ebtNXIrv3bxdRcEUzQeSMt/r9kJ+XGeLRaqJcUMJS7IR1X/jO7ofQs
         uvNQ==
X-Forwarded-Encrypted: i=1; AL+hErFNDhUQcvuGFLlYHJTse0B8wpcXu6NzunK6EJqMpbMXEEiQRY1YqlPBa2KpEcFavLVBrqFwQS65fes=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZX+F55U4XSmwMoficFBpVcKhJ80PzDbrMT3HnzBhJm2KpHqjP
	sGx5NvqYxVKZDnrUQOm+JsniS5PCDODacCxIcNyiXUZfY6WpS/ys6AF62R+1iEzHzS0vx75hN6O
	g5YUhOyVY9DET49E0i4FLbZc7n+ug9peg3v59YlbKUaNF0ksAptQua+U9vjSFBG+R0H+TjdXSt4
	WhTw==
X-Gm-Gg: AZFdTZckrJYtJQGPytPnNLWNeG+cigC8VZKmVbE3SCsBAImRV88XiligX+pg5ZWjrL/
	McSwocCBnFtb/GObixJMt5T0APlgUsBayeRkWCpaNOmQrkLD6YSf2SM6eUiSAkckYrNFF+1M1/t
	HwPRfxv1F5PliMJmaOxZvV3DXW+FBMUYDNXBW1qhxSkIigMuCddWQT3IqxIG6naiahYogHqmTJG
	LoE5Gu7Jzg5fUlWvR8mye0p27kKLdhr6cHL2RIEHOCRAYccWXttvBokTTzbT/EOsRGxs3s3Kqlw
	Hpy8oSM36+uhvcZFv3tEtYPoHq3+Ka9H8UkU2iqWcFRaf6tyA+gohhPsIrsYVTOgxkq2UyFKO6C
	5e6YRawYSxOedtopFnNTUCaq9PMSsAs5TfIANICmDopjvuQMErZfCsJeyatr3pZwGw4HL3qxY0b
	gLloeEVPVakNd/xSwIReQ20Vmnddfaig9iAaZrP7mxK7+ja6AgtM6gKYsYIDeYNxM/Fr0=
X-Received: by 2002:a17:90a:1c97:b0:3b5:dd3e:91a5 with SMTP id 98e67ed59e1d1-3b8ea002e0emr111665a91.33.1797064031084;
        Sat, 12 Dec 2026 00:27:11 -0800 (PST)
X-Received: by 2002:a17:90a:1c97:b0:3b5:dd3e:91a5 with SMTP id 98e67ed59e1d1-3b8ea002e0emr111660a91.33.1797064030669;
        Sat, 12 Dec 2026 00:27:10 -0800 (PST)
Received: from resolute-linux.lxd (2001-b011-3808-be6e-a6cc-3bfc-3120-23b9.dynamic-ip6.hinet.net. [2001:b011:3808:be6e:a6cc:3bfc:3120:23b9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d8c3csm7434131a91.10.2026.12.12.00.27.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 00:27:10 -0800 (PST)
From: Aristo Chen <aristo.chen@canonical.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Mathias Nyman <mathias.nyman@linux.intel.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	Kannappan R <r.kannappan@intel.com>,
	Amardeep Rai <amardeep.rai@intel.com>,
	Michal Pecio <michal.pecio@gmail.com>,
	linux-usb@vger.kernel.org,
	Aristo Chen <aristo.chen@canonical.com>
Subject: [PATCH 0/2] usb: core: check the eUSB2 isoc endpoint companion descriptor
Date: Sat, 12 Dec 2026 08:23:02 +0000
Message-ID: <20261212082304.238297-1-aristo.chen@canonical.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This series adds the missing checks to the parser of the eUSB2
isochronous endpoint companion descriptor in USB core.

Patch 1 ignores a companion that is too short or that has a packet
size of 0. With a packet size of 0, xHCI divides by zero when an
isochronous URB is queued for the endpoint. This needs a controller
with the Double Isochronous IN Bandwidth capability.

Patch 2 limits the two values of the companion. A packet size above
1024 or a dwBytesPerInterval of 0 is not accepted, and
dwBytesPerInterval is limited to 6 packets. In mainline I did not find
a way to write outside a buffer without this patch, so it is not
marked for stable. It makes USB core treat these values like the ones
of other endpoints.

Patch 1 does not need patch 2.

I do not have the text of the ECN. I took the two upper limits in
patch 2 from the kernel code: 1024 bytes for a high speed packet and 6
packets per microframe. Please tell me if the ECN says something else,
for example about bits 12:11 of wMaxPacketSize in the companion.

I do not have such a device, and no controller with the capability. I
tested with a KUnit test under User Mode Linux. A small gadget driver
on dummy_hcd returns hand made descriptors, and the test checks what
USB core stores and what usb_submit_urb() accepts. With KASAN and
UBSAN, on mainline commit c7e6e95444f8:

  no patch:       1 of 8 cases passes (the valid companion)
  patch 1 only:   3 of 8 cases pass
  both patches:   all 8 cases pass, no KASAN or UBSAN report

I also built config.o with W=1 for x86_64 and arm64.

The division in xHCI comes from reading the code. dummy_hcd does not
use the packet size of the companion, so the test does not reach it.
I do not know if a real controller accepts an endpoint with a packet
size of 0.

The test is not part of this series. I can send it on request.

AI tools were used for this series. The missing checks were found by
an AI code review of USB core. I used an AI coding assistant (Claude
Code) to write the KUnit test, both patches and their descriptions. A
second AI tool (GitHub Copilot) reviewed the patches. I have reviewed
all of it.

Aristo Chen (2):
  usb: core: ignore invalid eUSB2 isoc endpoint companion descriptors
  usb: core: limit the values of the eUSB2 isoc endpoint companion

 drivers/usb/core/config.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)


base-commit: c7e6e95444f8ce006354c276220cbcf1948d086a
-- 
2.53.0

