Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962725;
	b=F2mnuUWb2fqRKWJ+JicrWefzfefPc3OAB6WOeW4J0SEwfFi9W3pBAFqs5sD8zzceTzmQ
	 z384x3tYdxkdTCy3EE06mUOOUV91n9TNOuPrvJYqc3ACIJ5Lqp+LdLiyJMGcXCiOlHULe
	 VrC/+IgNIjS/NOGz56RYryH56iCcHIGzdcOAwAbTepwi1JmfGvBS4wUlfqMsur59MJ8yg
	 ZzOBfu+eAEayzzJylVPyLgWoPl/rTyt/Xy6OLIH02mniJjLBGI6fELEYlxqLik/2g0SQX
	 d/RFRI2TQ+vbIcvgqyb3yj4aGazM8UaxkuTqEeStraCa6hJSUk7saZ3UCuJg/w1hvzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962725;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KxSaByKAYbeLlmLuAG8mckxcF2L56zFb9c0kBN+HLns=;
	b=ijAhwHXN5S04/4/6RRzc4BCXwGsAFZeYP/uzvKpjT+ZBMawGay5Q/M01VRnBk92TVvZl
	 XCsMYpwBQAlic+lAsC80gzZMpFjskf0zkgt2WJdg1hbd1wCmE9I2BUYircaQ4c08TF78d
	 KbsJxdL/fpn8BtcW9qIJqHAm8xl9ny9plDtuRHso0aUHsKK7+ZWDyb4CO008Yjxy8x90z
	 Xic+aqsawQKiGBmOAHh3GqKnBDKAQN8MesOzjVEhAbhPW230+/33HX01ucu6eHOmDApsi
	 POqRay+VKGEXUQ4mNf6g5Ln6ULH8pCaEouqejpFyqwTl4mjbzRwk3qBXhQwA8CK6LAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PpTpq+By;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01D8A606A333
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 18:05:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PpTpq+By
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C095D1F000D9;
	Tue, 22 Dec 2026 18:05:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797962724;
	bh=KxSaByKAYbeLlmLuAG8mckxcF2L56zFb9c0kBN+HLns=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PpTpq+By3V8gZsr7/JasJD+rj51nT2Sfe1byOji2469TDquZcTCQWYjaLFtaEzBz3
	 sVQKzFXkRmm3V/+3pIrBsftvP3VQEpCqFm+9DOlp8R/Cec3WWu9h7RRIUrUa/8xJ5N
	 OCnqPM+0FdFTcK+ZQN+1eppz9Vjb37xwiyIW7Z/tUxaFeBN+g9jwZ2fxD5RhkgKMd+
	 aCxJFusnAIv2v1i294BOZw7V3OTE63m6If9+886pWg8M6yN81nl1T16yNqrZ3UbaBI
	 5M1zifJkne7cTrgsCvUNBc+mTSCYudmpEgaKfggxHZqX4fejjl1zvNa5+DIU6s6Og4
	 GoVpG20ZkW3UQ==
Message-ID: <sashiko-outbox-284765@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 6/7] USB: serial: ch341: do not log -EPERM on
 interrupt urb resubmission
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mateusz Sikora" <ms1qaz@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261222175732.58496-7-ms1qaz@gmail.com>
References: <20261222175732.58496-1-ms1qaz@gmail.com>
 <20261222175732.58496-7-ms1qaz@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 18:05:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: serial: ch341: missing Fixes trailer for interrupt urb
  error logging
--

commit 6181987ce472fb910ca457290799be3e5de178b3
Author: Mateusz Sikora <ms1qaz@gmail.com>

> USB: serial: ch341: do not log -EPERM on interrupt urb resubmission
>
> ch341_read_int_callback() logs every error from resubmitting the
> interrupt urb, including the -EPERM that usb_submit_urb() returns when
> the urb is being killed or poisoned, as on close and on suspend:
>
>   usb 1-1: ch341_read_int_callback - usb_submit_urb failed: -1
>
> That is not an error; cdc-acm and cypress_m8 do not log it either.
>
> It is logged when the interrupt urb completes with data just as it is
> being killed. That has always happened now and then, and it tends to
> happen more often with 32 read urbs (as ch341 will use), though it
> varies a lot between boots: opening a CH340 while it kept receiving at
> 921600 baud, reading for 0.3 s and closing it logged the error in 2 and
> 0 of 60 closes in two boots with two read urbs, and in 12, 1 and 0 of
> 60 in three boots with 32 read urbs. With nothing being received, none
> of the 60 closes in any of these boots logged it.
>
> This patch and its description were drafted with an AI assistant
> (Claude) and reviewed and tested by me.
>
> Signed-off-by: Mateusz Sikora <ms1qaz@gmail.com>

[Severity: Low]
This fixes spurious error logging in ch341_read_int_callback(), which
was introduced with the interrupt callback and its unconditional
dev_err() on resubmission.  Should this include:

  Fixes: 664d5df92e88 ("USB: usb-serial ch341: support for DTR/RTS/CTS")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222175732.5849=
6-1-ms1qaz@gmail.com?part=3D6
