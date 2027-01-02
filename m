Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798848042;
	b=2z6/8EFKOmBxvMa4diO/GIGrJC2fLmHpt2IlRaD8NS4Hm0MTtRtpKCRd1I6C3SIflE0c
	 6zFirQSwp9kS1yDh7biMyEwAzgyritCaxA9DZu3fU8FhkLUl3BF8SupsX3sUgqV1tARg8
	 Kg4pr8CnAS+BEOpibZc4SGAKB2O/ivnBPwG6lV7f9vY+7zJYlWQ9C8zx4Q0qyZlLhZJnc
	 oX2hGWtrVPt1F71/0tcqT8879LmKEJWu8VIZxpKZjDM89Wm2Rc1aY3+OUBOYqYn8zZwl9
	 8edTDGodonZy4iK+T9rmKoYgaTKv7qb6YkcqMVKu9AIZ+AFfFj2ryIRtw9bOCfsyT3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798848042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BxwwekMjX3W79vB+I2i5n+0RlubULbOW2rzCkEyH5JE=;
	b=fAVDQlKIPsUJQMfAXUCIx9cFy0fL1Cnz3qqLk7VO3a3pUcXpDBksZ28O/+rjgMsBEOui
	 Pjxefx/O+908IUnfCrvuYRZ4Vpto4lDfglJiXksXCSkClssSLitvkpZl6AVr8b9W5f3y5
	 y/qwgzm/1K9gUIuQjHiw4eyuIYjd+muE3g6mHoUQPgi6XYcH6DXNU9mZzMQD4+iB46NB1
	 hafBEwEB5vuMmFPG4pNcu+Co01ogy7dQpPcKvFa/sU9mA/YHQSpAv3Q+2NO/922u3Dk7Q
	 MFmD8540OHqzgbR09gy/SaeKOYBMRlta4zLHDpwSTXyWn2vZ6t/PirsGeE+BIJSslXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=akTCPgCG;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9040B606A684
	for <linux-usb@vger.kernel.org>; Sat,  2 Jan 2027 00:00:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9040B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=akTCPgCG
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f13c94e364so4049164f8f.0
        for <linux-usb@vger.kernel.org>; Fri, 01 Jan 2027 16:00:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798848040; x=1799452840; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BxwwekMjX3W79vB+I2i5n+0RlubULbOW2rzCkEyH5JE=;
        b=akTCPgCGeX/q78ib1cYSXUBwYVgZwmgETep8WSJqqLUu3i7cvbQWDPxYuUctx0ERbp
         fviCoxRxX562p7rbGQPW1XRAw5+94+2J3tomGBipZbbUzJDpJVIzkoevuGwFuLW8kNcT
         9WmNIU9mTuPm+5+PaoxAv0uEQyhkSEoTSnH7DkRvso4mKfpsFxuqcHhC2/58zLDdSc0r
         NUiLrXb/0LSFOEsFxQ0DH3IXPTlJzPVcI2uufK26qsbY4aJV4lmKouLh6lI7eabrTZeW
         q2eE9aVsJWeOcQdwcjZzRg9565YrbGv4mGsz4DOa30No8oedhPG7aBnt44lsPgHNqqy5
         THcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798848040; x=1799452840;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BxwwekMjX3W79vB+I2i5n+0RlubULbOW2rzCkEyH5JE=;
        b=knA44D+aiUdkwmyGajjF7Ht53UlecomMEnuST21C5B+28B/Y0w2alwskuihug9v+FF
         V+ZKm3Hbuz4nwU+wsi+wa8B/8c8NiMJJf4Pc9mRxewlQrIGWmI8flMd7EWhShsdIK7d0
         7pMUJoEIfd09APRxeeA8r/eiPb5nWM7zw4+KC8grSx9QR+dXeUAW1iWPb9OUPHpcN8Jy
         X8rZzPSU1rpivPyL4zLwpbtn1Lgzmnin+5fV1X0N4Z9SRiMltRuJf5iCN7pr6Rt+GK+G
         36rWlueSgVbHjNVO1VE0uJYpj54OuUu2PgV42ci6kGjTVrByN9KW2vgWY9Kl829DCZyl
         Akkw==
X-Forwarded-Encrypted: i=1; AL+hErGSWmThBVPm9E7hvKkzfXVYIEXMLutT8FxRNF0qR2DtKBV4Zd0WMY9wgrxm70pUJaViY5DiXpt+dks=@vger.kernel.org
X-Gm-Message-State: AB4q+uHj71Ji/TKCFGQf3uQBObyKByQbI1lxCkarHLLZb60dArDsYCOt
	buBQczJKehWQwimYVqnwZOg+MX6YrWL1ODfeX5W5xrOnJu+WmOsggfbY
X-Gm-Gg: AZFdTZeZQtjRvbiGC9ORVbPx219GlAMvmnlettOirC2O11mQnIxzdUICIlENs2UzTcl
	07lfLXsNicniqqSM7KcO+yrIsyrr3ADFZkdS+TvGC9ZUvxdPRMtXcidd3rzyngwLrUKgZcMj+vM
	3WxnvFtDUs3jChZXGvsE629NZJvAm0E7dz5G/QTy8ZWjcpir/pI3DMFJek4+F9MEjvqnoB11xS7
	iRB+87d8E+7oCEbPCVHTska4XAgyx/p4cjKh/xwbgg1u71KWXzwYdK982YRH80tyv+25DhsGFxa
	tVVoxZCDqDiadlBEwI7kpoDyp0tCKnGVPls5SgqDaXB8oPyw/IhAjv9BHv1/Zweufal5nYFko5H
	8vY6gmTRHkPavD2Ra/oG1DGalv2UassoGK7I7S1z1FsfCosKeY7XptKd0Sop/TAEM6UdRRVCaNy
	+REmb5HWBxFlxAurV9E7U4EewENHBrLhKVWKfV0WpPAOpNfemRBCECerhhfY0TrlhazphV8FZFX
	t0+4/o7DVdw1kmI/G+nrVz2QRNF1f2cMhYKY4N4DXPSDkfTg1Jq9nqoPq8OnTzvTtXPOmelCigO
	Q1BSoom2skaGnXy1JXNGXSGJ/3NovIi8I4CT98CW8Enf6BmLeafdrrgP2uTOVq1EBkUBEmTfSaY
	ENIy2MdcexWhIGcsg2U71ZVIgBXVeOU0ssHDuC1EAAvi4U4drJxva/NkdSTh+qAU=
X-Received: by 2002:a05:6000:2204:b0:4f1:4b2b:660a with SMTP id ffacd0b85a97d-4f14b2b6b39mr52670925f8f.17.1798848039790;
        Fri, 01 Jan 2027 16:00:39 -0800 (PST)
Received: from Lenart-PC.local.wgn.si ([2a00:ee2:300:4d00::b27])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efae474099sm79286285f8f.1.2027.01.01.16.00.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 16:00:38 -0800 (PST)
From: Lenart Kos <koslenart@gmail.com>
To: Tomas Leypold <tomas@leypold.cz>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	linux-input@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [BUG] usbhid: logitech bolt (046d:c548) spuriously wakes system from suspend
Date: Sat,  2 Jan 2027 01:00:29 +0100
Message-ID: <20270102000029.311512-1-koslenart@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <5a6e9d44-52ca-4707-5b72-66d92dd799c4@leypold.cz>
References: <5a6e9d44-52ca-4707-5b72-66d92dd799c4@leypold.cz>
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

On Mon, Aug 10, 2026, Tomas Leypold wrote:
> Tried unbinding each of the four interfaces on its own, only interface
> 0 makes a difference.

Hi,

I have the same problem with an MX Keys S on a Bolt receiver, on a Lenovo
Legion Pro 5 16ARX8 with S3 and kernel 7.3.10 (Fedora), which has the
ALWAYS_POLL quirk. I think I found the cause: the Num Lock LED.

input_dev_suspend() turns off all active LEDs. The keyboard answers that
with a HID++ event, and if the receiver is already suspended by then, it
signals a remote wakeup. Interface 0 is the one with the LEDs, so that
would fit what you saw.

This is from usbmon, during a suspend that was aborted just before S3. I
did not touch the keyboard or the mouse:

  465.56  the interrupt URBs on all four interfaces are killed
  466.96  interface 2: 11 01 0e 00 00 00 ...

That is an event from device 1 (the MX Keys S), feature index 0x0e, which
is LOCK KEY STATE (0x4220) on this keyboard. The zero payload is what it
sends when Num Lock goes off.

Other things I checked:

  - With the system awake, sending the LED off report to interface 0
    through hidraw gives the same event after 0.5 to 1 s, 4 out of 4
    times. If the LED is already off, there is no event.
  - With Num Lock off and remote wakeup still enabled, the laptop stayed
    asleep until I woke it with the keyboard or mouse. I have only tried
    this once.

With Num Lock on it does not fail every time. Some suspends are aborted,
and others reach S3 and wake up within a few seconds.

Tomas, is Num Lock or Caps Lock on when it happens for you, and does
turning it off help?

I don't know what the right fix is. Could the LEDs be left alone for
devices that can wake the system, or be turned off early enough for the
answer to arrive before the device is suspended?

I can test patches. I used an AI assistant (Claude) for the debugging and
to help write this mail.

Lenart
