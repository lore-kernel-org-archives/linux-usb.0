Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797018426;
	b=IuPbTxBpFtwuXontMTcNnYg80H98y2kx8O+ri+2chw9wEPKl0ZrdtuVD26zvUMQnGZZn
	 nkNnyoxuUuj1MUgKn5EybEpD9lXBy35rKxUHm6N4LDbAGl/9dnnQceCb0yanMSG7nFdph
	 4LP2h1GRDNJgMPAeItCZltI2M4sr1MjMB8i6POFQrPCdt21qNV4mvc2Ao4qnw3JofCxVh
	 vbRAPVJ8u91wtxAA7PuubHmNCLvo5MhfnEO2bFUrEWf2TharOpDAXOEhoCVY8lDfRfwYq
	 RmvMT0LQgfc8PiuOX3gUrV0mexA8KSi/DpGFF3SfOCUckIfYkos60V12oogspn8yT/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018426;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=oNQgG+dhtfRNxsaq+d8PoQhxjGIBBV2hz6N2+GKobpI=;
	b=rOLLEWMDpBcDTeoqH8o/7n292ZnQ0HV5JnRuHMM5fOaf/Hkf7A72/7DTA48P252hq46O
	 sETDF0QqvSCWFuFoLdw02wga1j3L9nxnF52cvFS9hs25zU8YpjvyN8lniA7dWeQsmvGnf
	 cfMmt5+bmi4w73w63Mg9Z2y4Z9FK3QLrKXErUQXqORTrCyT3+o/WtjjtLykhR1aNpJ4ja
	 Yufbr8u4zQ6A69AodeA04M2YcE3Zn//XFih+XLDQP0U3SW6TEM57FuQP7Tx4iNbVQMaOv
	 na3JkBeSghQuMLcwIyJVz6itbanviBCt6tbUXGL4Pgskosi4t8Y5z/aaDNudMIArp0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IKRHxQX0;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7BBE606A31A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 19:47:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7BBE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IKRHxQX0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797018426;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=oNQgG+dhtfRNxsaq+d8PoQhxjGIBBV2hz6N2+GKobpI=;
	b=IKRHxQX0rQ6OC4DyLIazH1pBCz+1v3CwDU3dViND7fvIBkpQK6W4p23PWntfRkNUAEc6uf
	F4DZ3G2knaE1/XP3WUBHKGLlC4R6l4No9q1qor5Kv0ttOdlOplDamQ3YCaPaVmc9QztNnj
	QHvgaMrSVpmacka5WheBBB1/c9SsKEc=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-99-rPp2-LfSMQa0AB_KlWtT4A-1; Fri,
 11 Dec 2026 19:47:00 +0000
X-MC-Unique: rPp2-LfSMQa0AB_KlWtT4A-1
X-Mimecast-MFC-AGG-ID: rPp2-LfSMQa0AB_KlWtT4A_1797018418
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 2D8E31800476;
	Fri, 11 Dec 2026 19:46:58 +0000 (UTC)
Received: from acaringi-thinkpadx1carbongen12.rmtbr.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 39751180047A;
	Fri, 11 Dec 2026 19:46:54 +0000 (UTC)
From: Augusto Caringi <acaringi@redhat.com>
To: linux-usb@vger.kernel.org
Cc: mathias.nyman@linux.intel.com,
	rishabh.jain1198@gmail.com,
	superm1@kernel.org,
	gregkh@linuxfoundation.org,
	philipp.plocke@delta4.net,
	Augusto Caringi <acaringi@redhat.com>
Subject: Re: [REGRESSION] xhci: poweroff warm-reboots on AMD B550/Cezanne since "usb: pci-quirks: always assert xHCI OS ownership"
Date: Fri, 11 Dec 2026 16:46:13 -0300
Message-ID: <20261211194613.1558106-1-acaringi@redhat.com>
In-Reply-To: <274036b0-4913-4082-a548-da9d9289ef1a@delta4.net>
References: <274036b0-4913-4082-a548-da9d9289ef1a@delta4.net>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

Hi,

We are seeing a related but different symptom caused by the same commit
(555040535119) on AMD B350/Zen+ hardware: a hard boot freeze immediately
after the bootloader hands off to the kernel, rather than a warm reboot
on poweroff.

Affected hardware:
 - ASUS PRIME B350-PLUS (BIOS 6232, latest available), AMD Ryzen 3 3200G (Zen+/Picasso)
 - Also reported on ASUS PRIME B450-PLUS + Ryzen 2400G

Symptoms:
 - System freezes completely right after the bootloader; no kernel output at all
 - USB keyboard loses power at the freeze point
 - Alt+SysRq+B is unresponsive (consistent with the CPU being stuck in
   SMM, which masks NMIs)
 - Requires a hard reset to recover

Regression window: v7.3.6 (boots fine) -> v7.3.7 (freezes); confirmed
independently by multiple reporters on Fedora 44 and Fedora 45. Mainline
v7.4-rc5 is also affected.

Reverting 555040535119 fixes the boot freeze (confirmed via scratch build
on Fedora 45). Note that "XHCI Hand-off" was already enabled in the BIOS
on the affected B350-PLUS system, so that setting did not prevent the
issue. No newer BIOS firmware is available for the B350-PLUS.

Interestingly, on the B450-PLUS a BIOS update resolved the issue,
suggesting the SMM handler for xHCI ownership was fixed in newer firmware
-- but that path is unavailable to B350-PLUS owners.

Since the freeze occurs in quirk_usb_handoff_xhci() during boot (not at
shutdown), Michal's proposed xhci_shutdown() fix would not address this.
Combined with Philipp's finding that the xhci_shutdown() patch also does
not fix the B550 poweroff issue, we are planning to revert 555040535119
in Fedora. Do you have a different fix in mind upstream?

Red Hat Bugzilla reference: https://bugzilla.redhat.com/show_bug.cgi?id=2596433

Regards,
Augusto Caringi

