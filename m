Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578039;
	b=ZGf4AU8YTD9/7Kpapk1KtOi8GjZihZzCrAdEVNg1qiaPJvmJI605eO3PUyK9f1OQIlTd
	 l7/uKFudCrJygUH/qcyt2i1a8P7Wo8O1/6NNoXpjRWz1Ulhbfhk24UdylrgYk42P5vz4b
	 idIWE2dmZD2vIHVzxykt0CgQRQPf/lCyILHdwR98xCpVcRkil3J7xjNJAgcHyRTZ2SygO
	 Zu/hcVwbj4V2c0TLJNsxtD8uRT2LmFsSZrOuDV2jl0YTtnD58YTFZ01VvnvkNOxxcqpCu
	 mEK8ROAS97iuZibyw+QdvlWCTPGJk+taNm9vqoMRrmfqBjPvStl0JGp9AGrCqqcpQCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:Thread-Index:Content-Language:
	 Disposition-Notification-To;
	bh=OtdgR17naKrDLBMYVptd6gpuJVvd1MPCAwTTYtZTkMo=;
	b=2tDKGZUvNcthPf4HiTyazi7sZuXk1z0TPniwC1CBqRvK1QGy4UVsnmv/pnqPuYBysPsq
	 xuk2EgpYWP6mmBBvIwtGYGqShasOv5PslnI7obBU4Vm02iGRNyJnW2wIW62UfpGo81M9u
	 aFBZXOwl7XVa51hKAmXz0cErA/RVBB/Mh/Zcz3bCxUIZn/dV3k6wAyabptaymuAt1dXAo
	 kCAx2vjwDgSsK3lNvibvDTRoTnpsAwLq7ljh+jYY94RGlL1xOtXwq1qLV3cj4/3uUV5y1
	 e41Y7HkDBs7EOHPmN/EnfBlS0frX0G/N/AnvE/Dx6tAvSP9Bre5Wnw2c90TgaaFEuBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="eQ3z1/Zs";
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9756606A32F
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 07:13:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9756606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eQ3z1/Zs
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94b098d8ce5so105097385a.3
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 23:13:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797578038; x=1798182838; darn=vger.kernel.org;
        h=disposition-notification-to:content-language:thread-index
         :content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OtdgR17naKrDLBMYVptd6gpuJVvd1MPCAwTTYtZTkMo=;
        b=eQ3z1/Zs5r+wsZZXPeT+kvSSFgOEvm3YRf+Q+4PJwwd9Xt4XuakzO33YbxzguZbbHz
         /Wf9AampomT3dBxNei69GSqiWlXyf+Nm/Z4NIPmRvgi/9CcsrT1rN0bWNfVxXroChsfM
         XpoNdF5RE91umlIzanSx+sytIDlGbc6/tMuHs9sYOg05JvQ0KblkLEIkP2BOcuvHtBrU
         vVhWIeR/SvIAbJUEKtTwbxetxZa35DyOpsZy/Heka3ex57Y1P+tqdtITFrSm1pS3xXjP
         KhOd6jhgwS66Z+1b14bxfs6wfi+FzNzIoh0MbuJdOv/gyTpZ6bVCe+ug4Gzzs0JesYLT
         koCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797578038; x=1798182838;
        h=disposition-notification-to:content-language:thread-index
         :content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OtdgR17naKrDLBMYVptd6gpuJVvd1MPCAwTTYtZTkMo=;
        b=uzYHEjAmj1kXO4GJqOPiwFDCkz5twQF5vrFolASg8C73SxatMCY6/e2IW0yH9BdJ0i
         maup1Z1ZOfCZChsAfHhS/qfSdrEvb/XSP95nTGscwGUZ6Ej6A58AyTxANt8bgNirbdaS
         T3U2K5E8lmiqdPNEA5flaX4S1j2nYZwjFgvA4tp7ZiwCsUInzZTz3ZnXOp0oAK0ixSN2
         p5WAWKp4+S4WL/uOUJnwUwyCA2GGDvttlxNa5zsuXOHnJ7rQ7k5hjmFSlH1N4oY6PyB3
         PLvmoU3PFlgqulC0saeb4sRjO00DUHVQIj0tlTboJ8qqJpm7hoel0E2VAZC1xK1sko0y
         hVWw==
X-Forwarded-Encrypted: i=1; AL+hErFCwQw/39U9o4jXz+X+qYnGj2au6C9GZl7/bVqoGhph12eUYjbkT+iZBPKd6xiIzBRImMSjUjQi8HI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3qPm+p64bn89S4ALr7pAIOUvRgOh2ad+HrrnbCiwZtp4jI0yN
	LTx7uULsaMnpr80BuRaQA2jp8EmN2vWInYTTNSBsCL4C/bVL9po8VtLm
X-Gm-Gg: AZFdTZfvhKa3Pa/5xbMHIEogiut2VKARjXQj8mtQVHhk4RcMqBm1RX24fD8Z+EBlB3Y
	X9Wrvg39ZcPEZyMUibfDqmL+EFPB13Vme7jnEp5kG/XdnEAsuWc+SGpEfrIFTNh32ew5PZYW3jk
	lFYoOsGn6r9elsyG9dYn+6dqwXuyXc82bMUVvbaKYP5dTKJyQQ52k76e332Y8iBPmiKzBXWR6WZ
	fz2RyoF5yHNsZ9ZMmrTZVTuluI6nrQrLbYD1VEmlilrzryctrGpnf+8mu8BeIwr7jgFoxgVwU//
	yp+TRMZYfxj/ph3QvSfNlQgIyuWnDLWpjGlfKOFxsQJxI0DKR9zr4Lw3ICGREeg1IMDUcKfga0R
	hoXzsONbMbrzhqLG9DKRxJeiJGzY00gaJifN1rdcfvNoU9UNlYAnZHQ65z7UG0LhZuFEBvVY0qQ
	W4v29m9zdAaYnH/UFt+BW7Relbzq6PAaLE9GGAov00d5XRJXYAhD6qlPqatf4PrnmRQ6Vp2K+2P
	hNJBz0ZhaYUqPvFke9PIHo4SgyANQUDyIcSGyQ9y+W5BBUplfxKU1CaFEl1qfY+kcaTv/zR+rnW
	PVOXN98sUHHrlUhCCbJAeOou9ohzwxvD9yYVjRv3xFI+8V0JLQK9XQ676zJpe0tbEyMZIwHi0J5
	/xSgIBrxsRgd2QeSukFuNNthudA==
X-Received: by 2002:a05:620a:284c:b0:94c:901c:85c3 with SMTP id af79cd13be357-94f11efeeffmr809838785a.51.1797578037579;
        Thu, 17 Dec 2026 23:13:57 -0800 (PST)
Received: from HEXAGON (pool-99-250-26-42.cpe.net.cable.rogers.com. [99.250.26.42])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f07df7asm598627685a.34.2026.12.17.23.13.56
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 23:13:57 -0800 (PST)
From: "Joe Curzone" <jcurzone@gmail.com>
To: <marcomsousa@gmail.com>
Cc: <Alexander.Kovacs@amd.com>,
	<Shyam-sundar.S-k@amd.com>,
	<bhelgaas@google.com>,
	<linux-pci@vger.kernel.org>,
	<linux-pm@vger.kernel.org>,
	<linux-usb@vger.kernel.org>,
	<lukas@wunner.de>,
	<mika.westerberg@linux.intel.com>,
	<rafael@kernel.org>,
	<superm1@kernel.org>,
	<westeri@kernel.org>
Subject: Re: [BUG] AMD Strix Point USB4 (1022:150a): mid-s2idle pciehp hot-add causes D3cold->D0 failure and hard hang
Date: Fri, 18 Dec 2026 02:13:55 -0500
Message-ID: <!&!AAAAAAAAAAAuAAAAAAAAAId96PUQs1hJnXF6ORZSDyIBAMO2jhD3dRHOtM0AqgC7tuYAAAAAAA4AABAAAACGgAs7uHMuQoPHVVNZl55KAQAAAAA=@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailer: Microsoft Outlook 16.0
Thread-Index: Ad2OvllOvxJJ9opgQyCOLhKbIKUjTw==
Content-Language: en-ca

Hi Marco,

I can reproduce a similar USB4 hotplug failure on Strix Halo
with a standalone Ethernet adapter. The laptop remained awake
throughout. I have not tested the s2idle hang.

Hardware and software

ASUS ProArt PX13, Ryzen AI Max+ 395
BIOS HN7306EAC.314
Debian 13.8, kernel 7.3.4+deb13-amd64
AMD USB4 PCIe root port 0000:00:01.1 [1022:150a] rev 02
Wavlink USB4 10G Ethernet Adapter (0x25f, 0x342)
Marvell 0000:03:00.0 [1d6a:04c0], atlantic

Controlled reproduction

I disconnected the USB-C end of the working adapter, leaving
Ethernet connected, and reconnected it to the same USB-C port
approximately 40 seconds later.

The same USB4 router returned with authorized=1. The PCIe root
port remained in D3cold and the Marvell endpoint was absent
from PCI sysfs.

After 15.2 seconds with no enumeration, an unprivileged process
performed a single four-byte read at offset zero of:

/sys/bus/pci/devices/0000:00:01.1/config

The read returned 22 10 0a 15.

The root port immediately reported D0. The Marvell endpoint
was first observed 0.22 seconds after the read began, with
a 200 ms polling interval. Ethernet carrier and the assigned
IPv4 address were restored within 8.3 seconds.

No PCI rescan, reset, authorization change or power management
configuration change was performed.

On an earlier occurrence, more than four minutes elapsed
between USB4 rediscovery and PCI enumeration. Running

lspci -Dnnvv -s 0000:00:01

immediately preceded the pciehp Card present and Link Up
messages. Consequently, collecting diagnostic information
with lspci may itself mask the problem.

This failure has practical consequences for unattended systems
that depend on USB4 Ethernet connectivity. A routine cable
reconnection can leave the machine without wired access.

Could you please include Strix Halo in the investigation and
consider the awake hotplug failure independently of the
suspend issue?

Is there a proposed patch to test or a specific diagnostic
trace that would help establish where the wake is lost?

Please keep me on Cc, as I am not subscribed to the lists.

Thanks,

--
JC


