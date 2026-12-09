Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827691;
	b=kVQRSEXp6FzJ5bBYzVucqv4QkYCChRJm1ZCpz9TZKhsYfFktIUs4ND/qB2LjBDe72paU
	 V/adiK8ftsRam5FudgY7AXOe2A3yOkAmxquLSdabpBFZqPDmzqp8KKbrfdML7dZfrIKFS
	 04ywjnmeVNH6GCoNzNLRFjMjzfrt0YB3j7YXZ74wyAhQK1PtruzGeo69p/1knMFJwZY4W
	 t4yCHVe2YGK20WS3pdN83qh/ffcQnJ3k9NxcIFuK4rklGjGHYN9xH6h3lcxWOeZOS0u6v
	 bccXKERqGI828ewoM+kSQTbPquHsfkCDdKVl3Co03xUdp1lW7fj+M3iqAQWEwF9SHzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827691;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=Dm9Iwi7ABcJ3Tgx1A3YLk1OM8MwJO9fN+H56gpO3qy8=;
	b=4S5uKJ9A4e257x7NE1q1ExYl5pDtaBznW25t7YJTgJ1ZksAHztaXxQtfppRiT5wIAxyh
	 3Yptu6zevSYvbhyTSbkLreT9FLeVHUxp+rSi9n7yaFMV6p6EFI+SIP0UjQDTN4SalxP88
	 1sLB7KhScQ0HL7oMQjE9ReU3plhbDa+SFa1IZWLVbUuCBwiSb4MgrG2O3B4Q2D/+/SBMP
	 S+ljhxtG4+CdDS71wExQnowU7xxAKJ/KEmH5j6WByMG7IFDYyI9T3Xy0sevAfBf5GkNdD
	 qLGL+6LCiFMC40DQkmUYuR9Z7GGH73nuI7TH4cQ49XnfNBsWO1vmV5dhi62aXAkG5cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bojanowski.me;
	spf=pass smtp.mailfrom=bojanowski.me;
	dkim=pass header.d=bojanowski.me header.i=@bojanowski.me header.a=rsa-sha256 header.s=MBO0001 header.b=r2BkwJlG;
	arc=none smtp.remote-ip=80.241.56.171
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54F38606A32D
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 14:48:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54F38606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bojanowski.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bojanowski.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bojanowski.me header.i=@bojanowski.me header.a=rsa-sha256 header.s=MBO0001 header.b=r2BkwJlG
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jkzGZ4RV0zMllX;
	Wed, 09 Dec 2026 15:48:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bojanowski.me;
	s=MBO0001; t=1796827686;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Dm9Iwi7ABcJ3Tgx1A3YLk1OM8MwJO9fN+H56gpO3qy8=;
	b=r2BkwJlGdaOCUHQLI9tb5Ja9vg2w4vO8TECcWGAyMi0yRLzwkv5oMKSzmOZoEbtT5Gz8fO
	b3QiPHzSQXZ0zHtL2IEuPmd00CRW7ZVbiyqK7FbYL7tylbj4a0lW4YAVBRcMVclZh5l69A
	T++0y9Ikx8xVPm9USUoqyw2yawH59Jl/KQ8123bwfuy8q5OwfRjirGCvkfca5FkiXhknpd
	bwOaqlM227fbHNZWSaVoWfzWuppHZDoWkURry0/O3t8oUeXKl5Es5+mQusHaMxULab57fc
	R9IIqSUfUNFHCuvrtwZ1LWw4t+92D4Wf+jd1sUXYRkPwgGkciR8WfeF4wu7c4A==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of tomasz@bojanowski.me designates 2001:67c:2050:b231:465::102 as permitted sender) smtp.mailfrom=tomasz@bojanowski.me
From: Tomasz Bojanowski <tomasz@bojanowski.me>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	Mathias Nyman <mathias.nyman@linux.intel.com>,
	Alan Stern <stern@rowland.harvard.edu>
Subject: Re: usb: port: peering by location fails for all ports of an onboard hub (MSI MS-7E61)
Date: Wed,  9 Dec 2026 15:48:05 +0100
Message-ID: <20261209144805.15248-1-tomasz@bojanowski.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <2026120941-copartner-disfigure-c658@gregkh>
References: <20261208225636.12452-1-tomasz@bojanowski.me> <2026120941-copartner-disfigure-c658@gregkh>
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
X-Rspamd-Queue-Id: 4jkzGZ4RV0zMllX

On Wed, Dec 09, 2026 at 08:39:33 +0900, Greg Kroah-Hartman wrote:
> Then the ACPI tables need to get fixed in the bios.  Have you reported
> this bug to the vendor to get it resolved?

Yes, I filed it with MSI support right after sending this, with the
acpidump attached.

> Fix it in the firmware please, as that's obviously wrong.

Understood, thanks for looking at it.

Tomasz
