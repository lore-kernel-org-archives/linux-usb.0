Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798483459;
	b=JngyBTBgmHJfVPq5q+2RZwUA8VyfQYh0ouHix6sLZ3lMXoJHR4i2hm50Vxf+0ousAzff
	 3eNDJLDKSD/sYL3ZYHJkTVUNeiVqetC+SeUzFBqoS/wxxwQZhGsCfqEPgi9GLQ9XgrMGm
	 KRrqcjAeDe48RHLqk4QIwbMuODAa6YbKxQMWVR2DXjJ0I50T8YDopDi9pdGfLj3QHR+Ip
	 azanbQh9RsqNmzsVM4yIcvVXQEqkAwfu6BTHh2IX2A88jSGKM+cmT2YCgAhpd8u25+i1R
	 DgxJ0i8qBf7dD05cMTF4SqfzNBMhr6xCiFtfpEG5SYk9b0iVZfCNmsQCvtk/pdQecqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798483459;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8v6foWIFZxb7B6w1RybhfM8moad5PSRtDS5kKBbAaiE=;
	b=u07rACWcC37hMMwvIWFiH7lcdGXo+8OltgcpRI57WujJcHQb2og7Mlx3a9NLR5nJ8H6V
	 0le0nH+fKNmuzQfgAGl4OGnc24/zZTha5GHKrH7fctsmeHMV0UXALHuOo89y5KLUteIsV
	 9NAdiRXkQwQfW04JMOkG2hyj1G08G+kRJDQwF33GuwlfAR2p/dwxgpyXS4bP1PMHI0ON8
	 QU5rDTYkvb3Kt2hdEvuM2b8fqDUeF9EZ/bJ+hXRwVv1XihnXiNPsyqDWaH2zFpdVqxR7d
	 HP7ONlBaoiTwLmDb8Q1LOCtz+hxA9bD/MiYyMbhEGkZkhVyt9Gz6nVxzjP1J4vccF5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xy9hs2Jt;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8254606A31F
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 18:44:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8254606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xy9hs2Jt
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3bbf7ca2ef8so2029506a91.1
        for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 10:44:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798483458; x=1799088258; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8v6foWIFZxb7B6w1RybhfM8moad5PSRtDS5kKBbAaiE=;
        b=xy9hs2Jt8vboHSrL0YYJziu/b4j5wqavvWkTOtQ/arT9AZ4xr8KI66q8ufvAsQzL+O
         fJ4RD44Zly436a7s/CyTro/LAKAHlC7qqnry9ZzP+Z0ucF3WfC1/xaLXWV/jnfx0hSxI
         ZLMsbc2MNgK9fPuzLiqlrWSqnxyGFDo3ojkaZZEDlVgx61iggh2UPx900l1TNNAAo58F
         ft4qmTTjrjabRrgcZS4IUM0aq1mdhAlifjDacxBFpwMz3xG0f74OlGWny9d+3eJ3quv6
         hYy8t+36fetqfxge/al4EaYltWb3esukaZ1PF5z72ojPO7dUfEP93PlO1GFM1qy1t5wM
         /hsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798483458; x=1799088258;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8v6foWIFZxb7B6w1RybhfM8moad5PSRtDS5kKBbAaiE=;
        b=DnRE4VoJr3q/bBmmBPahMl+Lm3pMzlj4CIMIQ9XlkE/8oTsc3DGHPdiVaYRYN1vtj8
         js7HPSjbIOSTwlm4KBom2SadDszdaQMqsE4PHduPjJ+esPz6V5GRgiVPjOggbn+vcjbF
         wgG9mjI+O0dGjCYKJkvmc/USb9jSBEYr987kZl6b0jdflvRW282lYO2Aw1d7+ZmdxDa2
         PjkkRYxIWaCyMXvHRUAYLyjI6ZczscpBi4obH9MndrEtVHUInC1r5AwGfJqOXgpw6FHN
         ny8xbNwGTgTIO6T6R05vRJ/D4taMDjNvRUPqCC0QDg6YMsbVMjt4KK6B2V+sg4liRsOJ
         HyHA==
X-Forwarded-Encrypted: i=1; AL+hErEsyhM6gQNsrhFUx54eS73NKuhvSlSZE0ll3uHYZQ2bRu5I6FMvoi1Frio7xnpaFieUKJ3thSMoLWI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFO2+SGkRYeJFfO/SRw/XXtKH0PtwqsiqXfHKaKa8T+lI+SzNts
	zVPKO8y6f7cDAjaX1sGXlM+6FV0xketkWYCTqTJu7foxK0VuRoV2e5XvcdUKJA==
X-Gm-Gg: AZFdTZeVBRAWtGxPTyuRqX4DcSv/iH6ZXP32x8Bfzh0xf3b/tJ/HD1xgvOaFj39ZZrs
	VNvPLck8Jiw+JUEnGzNW7x7fNz5I++vf9vuEX3DsvdOb7eQNL5LMibyFBPFYZO9iIU/Wa2t35fJ
	ycR9XH/QtSH3nwsRFeaR0/eWzSugUGDXh9iQE27QSmGcpfrU0h9GRPmtR/y0XpOA2Bj1xjbHYdM
	Eh4uB8VsAPFzmGYgsGM2AugJIdwfUAKKcs+nxy+hl/uXWC5w0vaS1LnoSP43eeplOsTiSMP0FzW
	xBEYy/A3zmiZQYDgFS1/PvdAgrpDGWjeGzvzVyXtqLjU1lyUyc/kQTqgcF4rVIBu9COEWjPKOkf
	KUt4PUoUcBtK7vSKRMDM/wJmsoy/Xco8H/R77jW5ZASW/5hdktld1NmvoK7gPLlNc5CqsqPuEtT
	VTDkCtsH0YucprS0ZHbkmMpd7cHvCHfWMyZoJqaBBAjS6tuA8SxQk+HOGnQVr0fhBPCYBnYdNTF
	djMwbKMp8Qj6dfAZ+PUQqRILjQdDOhWJt7kc5wbJsQr6QVlWk8mXra9qXU4MIJL/0XK65z2MDde
	Y2slchRZQOEXM7/Et6L4TEGyE1nI5812tf1LPRqK6HWzmSW9DzX7Poc0L+n/1ykD+muvIR02Vjd
	VQMahHXFlrwoWxWvuiwgvL6PPRHb5CIuBuf8=
X-Received: by 2002:a17:90b:2f0f:b0:3bb:ff17:fa50 with SMTP id 98e67ed59e1d1-3bbff17fc37mr14018583a91.51.1798483457899;
        Mon, 28 Dec 2026 10:44:17 -0800 (PST)
Received: from jarvis.. ([240e:368:c003:9471:aab8:e0ff:fe03:522e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba0b0f367sm39110117a91.4.2026.12.28.10.43.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 10:44:16 -0800 (PST)
From: "Roxy.li" <lee.lockhey@gmail.com>
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org
Subject: [PATCH 0/2] USB: serial: xr: add reset-resume support
Date: Tue, 29 Dec 2026 02:40:29 +0800
Message-Id: <20261228184031.1527560-1-lee.lockhey@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Roxy.li <liluoxi.llx@alibaba-inc.com>

The xr driver currently lacks reset-resume support, causing USB
serial ports to be disconnected and reprobed when the device is
reset during system resume.

On an OK8MP with an XR21V1414, keeping all four ports open across
suspend resulted in ttyUSB0-3 being replaced by ttyUSB4-7. The
original file descriptors were no longer usable.

This series adds reset-resume support by caching the UART settings
and restoring them before restarting I/O. This also allows manually
controlled modem outputs and break state to be restored independently
of the tty settings.

Tested on an XR21V1414 using internal UART loopback on all four
ports. The original file descriptors remained usable across suspend
and resume.

Roxy

Roxy.li (2):
  USB: serial: xr: cache UART settings for reset-resume
  USB: serial: xr: add reset-resume support

 drivers/usb/serial/xr_serial.c | 294 ++++++++++++++++++++++++++++++-----------
 1 file changed, 216 insertions(+), 78 deletions(-)

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.34.1

