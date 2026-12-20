Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.228.185.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797771461;
	b=v2jcS38owPSUpdbgRjQ709mE0+OSuYRHbNx4aXKWzz4rXBksQodWa8yOaExbowSIdESa
	 eiM5g+pJ7Hf02wdL7ZG4/uW+yECS80SycNDh4AFy7TPGfD/IorlJeFiuYxpxyt2a0C1RK
	 VJ1hBQdbcq4BBjNwpmChBDWs0hn39u0O7DtHTXrEJvTqddAsrIwaZh5NjyptjUpSdyeXs
	 iAN56Y+H/5CafPY/cy6G7evAUrjszyfHE6Y6+iSBaE9cIld7Z6n5cwz9v9cPzMb5UhbBW
	 nouKBF6PfpjOow+skOHb9uD01uQ1Nl5iLV3d4OqMnogvIKoY4WT99aq186WBQ1p5VkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797771461;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Received:Received:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type:X-Smtpcorp-Track:Feedback-ID:
	 X-Report-Abuse;
	bh=qFxSBx1/obyhndR+bq68tk5JjI0KfjiH9CR5N7tPfZU=;
	b=HjeZzhd0QspXfVRO0XcQ+B8uRRQdHC85/WH94BIFDu2fqtFkGNfIcVB1nDrBvdb9bkAk
	 qBsOcPfjIrwuaovP8uFv8PEK3A5tngEA6SYoydF38upg2In6eeH+d5ycIzxdmcFOUO/Vb
	 UkhHIKbrA3PQOmCSoF2DXYDcfLgThdR1ZwLMrRcEiC96zFmLzJCKtqVMmsqAjWJ8tX6P8
	 c3ffuMglWp89r4n/Nyb7qoVwXRXmqUap5pNe4pLfP1j5MO264aY0RacsjZwvHGU/Mb0m0
	 xx7aUVchoLGbRYZI8BIu1wSuYcJzpZSg6TtTFSejkODYlnSjsZJdqKWSgq3NBXH8Kjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dilluti0n.com;
	spf=pass smtp.mailfrom=em840244.dilluti0n.com;
	dkim=pass header.d=smtpservice.net header.i=@smtpservice.net header.a=rsa-sha256 header.s=mi0c40.a1-4.dyn header.b=nFyGeyG3;
	dkim=pass header.d=dilluti0n.com header.i=@dilluti0n.com header.a=rsa-sha256 header.s=s840244 header.b=GZGyvPnB;
	arc=none smtp.remote-ip=43.228.185.178
Received: from a1i434.smtp2go.com (a1i434.smtp2go.com [43.228.185.178])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 135B3606A31A
	for <linux-usb@vger.kernel.org>; Sun, 20 Dec 2026 12:57:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 135B3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dilluti0n.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em840244.dilluti0n.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=smtpservice.net header.i=@smtpservice.net header.a=rsa-sha256 header.s=mi0c40.a1-4.dyn header.b=nFyGeyG3;
	dkim=pass (2048-bit key, unprotected) header.d=dilluti0n.com header.i=@dilluti0n.com header.a=rsa-sha256 header.s=s840244 header.b=GZGyvPnB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=smtpservice.net; s=mi0c40.a1-4.dyn; x=1797772360; h=Feedback-ID:
	X-Smtpcorp-Track:Message-ID:Date:Subject:To:From:Reply-To:Sender:
	List-Unsubscribe:List-Unsubscribe-Post;
	bh=qFxSBx1/obyhndR+bq68tk5JjI0KfjiH9CR5N7tPfZU=; b=nFyGeyG3OZQ/IBNClTqtiekZAj
	4r+WhaPbbZKYPIto05+knIszlVkURdLtqEs7+pwxwP40NK0QfX3KLsAGY9ByauH5tTkZwS+AmRiPj
	ssZDKQyjH0fbAvV70ZRV02aHgF9dr4MYbb3TS1FLFbvrDxGeZ81j7R7twnbKk0ZHKZ1PqDz4mZQOK
	cHTQ0+hdrW9kjQkxrPcgaLAsWm6yq7mC9W92yxcRKOu0W8M1/CvPz4sCrHc2VnNrOM+wnJf6Hubwp
	WXNEa9cMxnhKzHOYJX6bzn+SkRbCnjsbvlNjpBT/62AH3jDakpWpII8Pb89eAG9qs7Kj7wE+9ad5A
	sVSS9B6g==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dilluti0n.com;
 i=@dilluti0n.com; q=dns/txt; s=s840244; t=1797771460; h=from : subject
 : to : message-id : date;
 bh=qFxSBx1/obyhndR+bq68tk5JjI0KfjiH9CR5N7tPfZU=;
 b=GZGyvPnBugg7orOcb+v33/f9B6+BvQ3r3LJUpIb341QCVNSNfJK4QrMc7hooVPwETI1n5
 kJBctUKSZjzn9wxwP6BqgPVk17r8QcWGk4sFnYbxBznd4XMYLr+xNzl0cXReD5vVrIFVIUn
 4JS/s7yxb62hq9T3fUhtb3OFQdPCSx5dz/xEBDHlGRjUAwI1bvKa0HSB6V5s2sgss0oNCEq
 vg5oF86g4wrcsqt5Pc2/du0zB/FUdESMrI+Lwdbh4d6Dr35dsLeEJysZbHnfvlFGXB0+7n5
 nuVZmniS+X/bLYfYPWqmfzAO6+AlXUEvkUrpJXU/3ylByQn7CjhOwu9k/5Tw==
Received: from [10.45.33.53] (helo=SmtpCorp) by smtpcorp.com with esmtpsa
 (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
 (Exim 4.94.2-S2G) (envelope-from <hskim@dilluti0n.com>)
 id 1xfGTP-bD9kkG-PP; Sun, 20 Dec 2026 12:57:11 +0000
Received: from [10.40.244.132] (helo=dilluti0n.com)
 by smtpcorp.com with esmtpsa
 (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
 (Exim 4.100.3) (envelope-from <hskim@dilluti0n.com>)
 id 1xfGTO-4o5NDgrrXY8-eqkz; Sun, 20 Dec 2026 12:57:11 +0000
Received: from localhost (<unknown> [10.42.0.2])
 by dilluti0n.com (OpenSMTPD) with ESMTP id 44e7dfa1;
 Sun, 20 Dec 2026 12:57:03 +0000 (UTC)
From: Hee-Suk Kim <hskim@dilluti0n.com>
To: Greg KH <gregkh@linuxfoundation.org>, Linus Torvalds
 <torvalds@linux-foundation.org>, Linux kernel regressions list
 <regressions@lists.linux.dev>, LKML <linux-kernel@vger.kernel.org>,
 linux-usb@vger.kernel.org
Cc: Thorsten Leemhuis <regressions@leemhuis.info>, Philipp Plocke
 <philipp.plocke@delta4.net>, Augusto Caringi <acaringi@redhat.com>, Mario
 Limonciello <mario.limonciello@amd.com>
Subject: Re: [PATCH] Revert "usb: pci-quirks: always assert xHCI OS ownership"
In-Reply-To: <2026121915-grant-food-0328@gregkh>
References: <c18c2bfd-3a97-4abe-a098-c8bf105e9c7a@leemhuis.info>
 <2026121910-collapse-unbeaten-104d@gregkh>
 <2026121915-grant-food-0328@gregkh>
Date: Sun, 20 Dec 2026 21:57:03 +0900
Message-ID: <87tsk8p0tc.fsf@dilluti0n.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-Smtpcorp-Track: xUp72ZefTevj.EVDPy77A3QSw.YfgEmwmEsKf
Feedback-ID: 840244m:840244atORciv:840244s5EMniRu6s
X-Report-Abuse: Please forward a copy of this message, including all headers,
 to <abuse-report@smtp2go.com>

Greg KH <gregkh@linuxfoundation.org> writes:

> From: Mario Limonciello <mario.limonciello@amd.com>
>
> This has caused some unexplainable cases that the system warm
> resets from S5.
>
> This reverts commit 5550405351199fe78f4a3cd606c07f5ad7220e1b.

FWIW, the reverted commit also introduced a boot hang on ASUS TUF
B450M-PLUS GAMING (BIOS 4622, Athlon 3000G), with xHCI controllers
[1022:43d5] and [1022:15e5].

It hung on

    EFI stub: Loaded initrd from LINUX_EFI_INITRD_MEDIA_GUID device path
    EFI stub: measured initrd data into PCR 9

and nothing further was printed.

So I added the following command line

     video=efifb:640x480 earlycon=efifb keep_bootcon fbcon=nodefer printk.time=1 panic=30

to get the messages on screen, but with them the boot
succeeded... much like Schroedinger's cat.

The sad part is that I had no way of knowing this commit had already
been reverted before spending five hours on the bisect
(v6.12.119..v6.12.120).

Anyway, I'm glad the problem has been fixed. Thank you.

hsk
