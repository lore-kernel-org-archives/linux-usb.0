Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.222.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796479907;
	b=zFh2LDlV/V4pNFR9pTGHL0JD982+hSZHB6mNtX5bga34v9tZFXUJYIzyJRVmzTyYLhfr
	 F31hr9EahaoBJgL+06B/e0Pvy4Q8clVAWz6ePZa5r+VnHueMUiRo0WMwTQmswZoe9cCKe
	 r3yE338DEuyLMLmMs8K/Zv4d4wMNHooX180Ry5kh5kCpCKUjGjv8x28Bz/uv+hyL/tXbj
	 t29fB43blXSbXOYZBJhP1Qb/pTYfzdVqSxrmQbLTbwOzbLnmb1WsR2MJ0fAExGy1f+oJM
	 L08IbuICwqYcsoo9ZbgmfHebWh15v5jFGyzv/hRZfG0njB9DwLO+zSOhzAHROc7t3GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796479907;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MailChannels-SenderId:X-MailChannels-Auth-Id:X-Eight-Hysterical:
	 X-MC-Loop-Signature:X-MC-Ingress-Time:Received:X-Hostinger-Mail-Ref:
	 X-Hostinger-Mail-Id:Received:DKIM-Signature:X-CM-Envelope:X-AuthUser:
	 X-CM-Analysis:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=mb/Pf/HlZhCbRZIx9SewdSLwTfo27lsp9vNj3ssW3jQ=;
	b=meJD6D0jQfai1Q6OF1Ko7UvpEuuDz6Ohno3GePnz7DPeKqCusNh9CEde9P7hiHjInbCU
	 DCvfX0OgfffpyJer9GmGSftm0Lm1dMLgBa1tmHt+QmqeB0TXdebFjnZDMyM05ub0DJh67
	 JBaGp0+A7CS4tqee0Xvsh6wWnSZ6E4h5UxJn6P/c34q+Z2lGAt1ic3ddBmY8JZgu/Jypt
	 QmIMM89sjesCGgDSp3QUfD49vSfTQR7i1BBmMQ7C18zOd/96OXjpC5hExK6R0v1Mf7jMo
	 VZnKrrcMXUCvnmpGzwpVc88Ft6A52L4nGDWLlXxCSILsrPdGh3R1GMshvEfX/fUCPTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kairaprime.com;
	spf=pass smtp.mailfrom=kairaprime.com;
	dkim=pass header.d=kairaprime.com header.i=@kairaprime.com header.a=rsa-sha256 header.s=hostingermail-a header.b=NGgn27c7;
	arc=none smtp.remote-ip=23.83.222.55
Received: from eastern.ash.relay.mailchannels.net (eastern.ash.relay.mailchannels.net [23.83.222.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA2D9606A32F
	for <linux-usb@vger.kernel.org>; Sat,  5 Dec 2026 14:11:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA2D9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kairaprime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kairaprime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kairaprime.com header.i=@kairaprime.com header.a=rsa-sha256 header.s=hostingermail-a header.b=NGgn27c7
X-Sender-Id: hostingeremail|x-authuser|ufuk@kairaprime.com
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id AF70A941D19
	for <linux-usb@vger.kernel.org>; Sat, 05 Dec 2026 14:11:40 +0000 (UTC)
Received: from fir3.relay.mail.hostinger.com (trex-green-1.trex.outbound.svc.cluster.local [100.96.7.119])
	(Authenticated sender: hostingeremail)
	by relay.mailchannels.net (Postfix) with ESMTPA id E09E19427EF
	for <linux-usb@vger.kernel.org>; Sat, 05 Dec 2026 14:11:35 +0000 (UTC)
X-Sender-Id: hostingeremail|x-authuser|ufuk@kairaprime.com
X-MC-Relay: Neutral
X-MailChannels-SenderId: hostingeremail|x-authuser|ufuk@kairaprime.com
X-MailChannels-Auth-Id: hostingeremail
X-Eight-Hysterical: 47bc006a385427a2_1796479900628_2264021674
X-MC-Loop-Signature: 1796479900628:622277669
X-MC-Ingress-Time: 1796479900628
Received: from fir3.relay.mail.hostinger.com (fir3.relay.mail.hostinger.com
 [148.222.54.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.96.7.119 (trex/8.0.2);
	Sat, 05 Dec 2026 14:11:40 +0000
X-Hostinger-Mail-Ref: eyJfQF8iOiJcXF8vIiwicmVjaXBpZW50IjoibGludXgtdXNiQHZnZXIua2VybmVsLm9yZyIsInR
	lbmFudCI6InVmdWs9a2FpcmFwcmltZS5jb20iLCJ4X2N1c3RvbWVyIjoidWZ1a0BrYWlyYXByaW
	1lLmNvbSJ9
X-Hostinger-Mail-Id: c65c0eb3f0b511f1bc73bc241188ec74
Received: from smtp.hostinger.com (94.110.69.244)
  by smtp.hostinger.com (KumoMTA ::ffff:127.0.0.1) 
  with ESMTPSA (TLSv1_3:TLS13_AES_256_GCM_SHA384)  id c65c0eb3f0b511f1bc73bc241188ec74 for <linux-usb@vger.kernel.org>;
  Sat, 5 Dec 2026 14:11:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kairaprime.com;
	s=hostingermail-a; t=1796479893;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mb/Pf/HlZhCbRZIx9SewdSLwTfo27lsp9vNj3ssW3jQ=;
	b=NGgn27c79RtipaYTsV/8JWTuBpkeZdaX1nPKtJGPu1UKyAJwNxgExhFpd166h9p2h5XhYl
	lA8ziG8LgokR3sTIT+lfFoKnAwl1e4taskKUNdiikc0uhZ/H4YWN+PKkd5OVyozpZyCRis
	mN+oXcXg0a/cAMZKYS1VATBqGGpBneTNmqeaXoE0FBXvB/NMhOvX4GkSyBykxAbu4rP0io
	gRaFsfJm6skjMM3qBQlxL3jxLOHAC5pGYRq5RKL77UhTr5yijLlbCe7siz+NoolTWo+l8n
	Xvdt2doPpL7nW4uBjJoKMbBT6FPq0BJAROZc1RwBxnr9qetscYlhlWzTSRb4+A==
X-CM-Envelope: MS4xfIVur16yZq5EV/+r8VZkRuKhcPksYYl9a9htRp2zqpr0R/c8D24QH6QD0ltLD1s35E1svwfGnJAxaqBqyby08KKN8trjWcJarUW3m/vjhmynh8s5uIoo FO04XZEhF88deSjWX8jcCshxfOwSkFdSa4ka6zrRtAFYPc6y6nKkuvAF42HKzjgyjcOtnMfuhYSXsd++VSmT4p112iZTOFhEV01M21/3CKjMuBFZXbV6uWPY /7FcJztfaPsYYPEF4hlhiFnBdgbQfpLr/NJUonlLAdh30JQoXNMAYwLNp8DspzCSUPwIw1RGYF9RqvlfrVzTzHfhgE48XaL080GMtCawA9O0ZUWT5lgU7h72 kluQzvynFLuw9NcQHuyMcs6mG4QVoDOOt6p+c2XO1qcrU+gI3aM=
X-AuthUser: ufuk@kairaprime.com
X-CM-Analysis: v=2.4 cv=CoDtcW4D c=1 sm=1 tr=0 ts=6b141b95 a=j1xvbcE0a2Xj2/IcAejDdQ==:117 a=j1xvbcE0a2Xj2/IcAejDdQ==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=SbHULL-TUm-zD8PSbaMA:9 a=QEXdDO2ut3YA:10
Received: from [127.0.1.1] ([94.110.69.244])
	by smtp.hostinger.com with ESMTPSA
	id GC4tBZQbFGsbZDYAms3YdA
	(envelope-from <ufuk@kairaprime.com>); Sat, 05 Dec 2026 14:11:32 +0000
From: Ufuk Kazan <ufuk@kairaprime.com>
To: Mika Westerberg <westeri@kernel.org>
Cc: Andreas Noever <andreas.noever@gmail.com>,
 Yehezkel Bernat <YehezkelShB@gmail.com>, Bjorn Helgaas <bhelgaas@google.com>,
 linux-usb@vger.kernel.org, linux-pci@vger.kernel.org, netdev@vger.kernel.org
Subject: Re: [BUG] thunderbolt: Titan Ridge (8086:15ea) hard platform hang
 under thunderbolt_net RX load; BIOS-enabled ASPM L1 + LTR survive
 pcie_aspm=off
In-Reply-To: <179646396933.3956466.15961095004833114090@kairaprime.com>
References: <179646396933.3956466.15961095004833114090@kairaprime.com>
Date: Sat, 05 Dec 2026 15:11:31 +0100
Message-ID: <179647989176.872911.14603165681111567690@kairaprime.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Correction to my report below: the XPS rows for ring 2048 and 4096
were not valid. A leftover modprobe.d file kept the module at
ring_size=1024 during those runs. I re-ran them with the ring size
verified after each reboot (20 s, 2 streams per direction, uncapped):

  XPS RX at ring 1024 / 2048 / 4096:
    from ZBook-A, one link:      66 /   0 /   0 errors/GB  (~1.7 GB/s)
    from ZBook-B, one link:      17 /   0 /   0 errors/GB  (~1.7 GB/s)
    both links at once, link A: 475 /   0 /   0 err/GB (1.09/1.38/1.38 GB/s)
    both links at once, link B: 331 /   0 /   0 errors/GB  (~1.4 GB/s)

So on the TB4 side a 2048-entry ring removes the receive errors
completely, also with both links loaded; 4096 adds nothing. The ZBook
numbers (ring 256 vs 1024) and the rest of the report stand.

Ufuk Kazan
