Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797675242;
	b=eLtfwoFlWTt5V/vFcVD6UofUP25+tI27kkz0OckDz7GlQ1JPouV21rRtzLQq3+W9JVAb
	 +/J2cdupFf/xztNBM1/B5FPfe5skf5n3n1CJBHuWhaNFlV2+Gh7Ja3SDTfBcldyuYrBhT
	 CdxmdWPr6HWGlkM81f1w6fcgfSVPxeY0RCkyDk8KtZHHwrEEYtDsl9bSVkT1loLgi81CI
	 Z1Fard+zEOhkTfUN6wcEzkBK6byaFTjXjGOQ5uANghpucVNGyzva5AOj5irBppXAfkIH6
	 j0RCdftdTbQAik02t7MKMhtFNS5W4ku9vKg00eqv9avffjAL9hSpcnsPU/61E7Im8zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797675242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lPYb+QnIkBtZutK6Vh109usT5iSFWcujayN9a0hy628=;
	b=oKB8dLDoIVQGvqHhQ1PNz149C2VrJrwtgGQJiYdGBDV1+rgzt3twNyKqhCcNoCdlb249
	 DXXf8Q/pOMj2iHW8IWOnVAlzRnvDeo9aBzcFtIEXK5m6s0lz0k5lvc6b2mJhw39bpyDdU
	 1d3FKiPZ4LWWR1oa+eJrZCMPiiPpN7mwjuYWQLmQuv5W+10IJtc6vX9Vy4JlWjzfleZiV
	 3+QimEDE/31mEey6BlMCu3sPsewn411bRWCAHxxN+qqv7Ka74cNFTPuu330fX4TBZ4u9n
	 WPvOuLOmB6wERgj76rEZDoNeE+sL4sjr1Lck9/gcE+8XuX+uNuK/v9E9qarpomGxY1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GMOAHFi7;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D24D606A32F
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 10:14:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D24D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GMOAHFi7
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so21185475e9.0
        for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 02:14:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797675240; x=1798280040; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lPYb+QnIkBtZutK6Vh109usT5iSFWcujayN9a0hy628=;
        b=GMOAHFi7QWRJcx1H4SXGi5w/R4dviathXJPqDJlcYnH4c16DvieXGvDl8FYSeA3oQ0
         15VJl8nEE7I7Clicynf4sIZlLQbkYpV12SYjtCn4tCkU0bcUOThqmLA9k07ri7vtiWs9
         YtAY8dmP2ohOWdmlQeeitl3Gx0wXB1+MBi0G6gtDEOIIiaXDYBRRYy0+w3maDXDWeYL9
         egbNQnYYYUW6tnpPKKuZX6tuYZWCORh9DkvziDmEohRwpUb5U4QiHXAUzi7kSTPyw65c
         GhrwnZ86jJurgF9ixUf/xmnUf8SSerAGGzip8k+VwC6EBCwV2jUvBDhbhn5lyx3JfyEU
         +jTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797675240; x=1798280040;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lPYb+QnIkBtZutK6Vh109usT5iSFWcujayN9a0hy628=;
        b=Zs3A1wU3xRgwbylqivLMV0Fc5iNG8S3vZB/8O3C6MD8z5mZJiu/BcNsB9q5Zr414ps
         Q0gGtyUpPoyt0VJHehQpdPu5e9s9LSF0NeyYohVC/UPJ7BxNsPlMEKLeCWP1JsgiaguV
         1Kjdm2WwXUlitUaShW19HKaQjU3I93dfKV3WO8IxPjn8H8dZbu/j3kB0KOI0FCLAnUEb
         tUNXwUihZL7g0fKu4gRuIqQdu7ObDSRawsXKX23u3wx/oPGh0WFSmk/LKrVNfx66j7t8
         fKv5phssWR2gOvcHCYJrtRq3LmDlFzw9uevTWDClEEJGAnbxd/yTp7J1pmwtJNEut7MT
         TQXw==
X-Gm-Message-State: AB4q+uFXvohtwQEzEZ86Jz7ABOQqNLk/JH6qxIYF5AsV52mvADMuG628
	kPKnhU3Chd5xJuKoE7Ca+nIYC96oOxFCL0Y/f9cP+TB0dpJrJqCOZ3hD
X-Gm-Gg: AZFdTZfgxv0M9250qf49PODu1xM2agTi25bTKkIBNj7U53sOChSE+najUyGHJykGrd7
	ZYcpYGXTfR2a3YKDRg+o4rLMVKdbSEU9j7T2HCuKyr0r/vRDrq2Q18/zclbmtgJQwqyBhde7dNt
	X/Cskp3rG0kAxjBJ3zDrPHfuVd0grq4lXPQpxE377k4x7l7N3p29XjDDIyrsy5uOUwuVUebVgpe
	W3Q9JVyQCy6Fx78gHaszXa+HCOuhuXwmQLQgzFWdTgd0cb+YUcBgdIzkKLfKARWsXWvp1Lqjvcn
	6O0YaqVn/5k9nVcsUtkNDDp5bz8j5MPA51fTnBv5OydEu+qjHebJzOWUTglCoKHdr5xIReB8Q6N
	14gjUFer4jphakLgez6k4Hznxi7wd0HJSFiHTT0Xot3KWqS81fogxtwavpIGREgDNK4b/ySx/qZ
	XwpIwDaiFHGifsx0Iv264s65NPiqasH/kk71mtAT7HohC39mJf6tOcbdWEA8smIBPwFi5jZ/Vo/
	EuRHcuFuWdXM0gw7qjQ0pMWwpKJGSgv6ovn9mN1x90h3p20471Vx0iTkP4PVyx4zif3a5/bC8eZ
	RlpysJeEyMYFY5KNCsKAtG4xoYX87KqNER/HnZkD48gYOqHNU55Ri6/Yo01LBz93eP4ZnNXoIrT
	fUzHbGS8P
X-Received: by 2002:a05:600c:621b:b0:4bd:92a2:7456 with SMTP id 5b1f17b1804b1-4bdb28d1e20mr17255975e9.32.1797675240454;
        Sat, 19 Dec 2026 02:14:00 -0800 (PST)
Received: from foxbook (bfi193.neoplus.adsl.tpnet.pl. [83.28.46.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46af74bsm77562565e9.2.2026.12.19.02.13.59
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Sat, 19 Dec 2026 02:14:00 -0800 (PST)
Date: Sat, 19 Dec 2026 11:14:08 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Christoph Krc <christoph@krc.cc>
Cc: linux-usb@vger.kernel.org, regressions@lists.linux.dev, Rishabh Jain
 <rishabh.jain1198@gmail.com>, Mathias Nyman
 <mathias.nyman@linux.intel.com>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>
Subject: Re: [REGRESSION] xhci: UVC webcam broken on AMD 800-series chipset
 since "usb: pci-quirks: always assert xHCI OS ownership"
Message-ID: <20261219111408.44d0eeeb.michal.pecio@gmail.com>
In-Reply-To: <ab538216-9173-46d1-ad5d-62bd7c4fe626@krc.cc>
References: <caba4f94-7995-4e11-898a-f282c76cda21@krc.cc>
	<20261219092256.35e07fe7.michal.pecio@gmail.com>
	<ab538216-9173-46d1-ad5d-62bd7c4fe626@krc.cc>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sat, 19 Dec 2026 10:00:15 +0100 (CET), Christoph Krc wrote:
> No debug patch was applied. The USBLEGSUP values were read from the
> standard debugfs file (reg-ext-legsup:00), the trace was taken with
> the regular xhci-hcd tracepoints.

Oh, OK, I didn't realize that debugfs shows this register.

> I have not tested a revert, I couldn't get a self-built kernel to boot
> with Secure Boot. The evidence is from Fedora kernels only: 7.3.6
> works, 7.3.7 fails, and 555040535119 is the only xHCI change between
> them that applies to this hardware.

Makes sense. And we do have a confirmation on other AMD machine, plus
many other confirmed problems. This commit will be reverted.

> I'm happy to test a Fedora scratch build with the revert if someone
> can provide one.

Fedora suggested that they may revert it without waiting for upstream,
but I don't know if it happened or will happen, and when.

> Low-bandwidth modes on the bad kernel (7.3.9, 5 Gbps link, chipset xHCI):
> - YUYV 160x120, 640x480: OK
> - YUYV 1280x720: fails
> - MJPEG 160x120, 640x480: OK
> - MJPEG 1280x720, 1920x1080: fails
> On 7.3.6 all of these work, up to MJPEG 3840x2160.

Looks similar to the known bug in old chipsets, triggered by using
multiple bursts. Can you send 'lsusb -v' of this camera?

Regards,
Michal
