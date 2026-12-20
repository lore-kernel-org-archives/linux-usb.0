Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.228.185.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797779881;
	b=MvThpZY7StsxoZW5G5q5yXkg3RcBn0XXbBWetngUNrxe0wbYnhV5A2v4WEbV3nO0n830
	 aXKvF5UTA0jZ2tZ5q0TW/qgzqFkq1pfb0PntQ5k6j+FOTeD0LNM87NbKNEsOIOtB4/JcX
	 GZZbfoBLpEpmqq//z0r2wzS+NTRbzdfZ2GY7C2kXZS3lW3t2ihL1Ggtlqj2/o4l/N/ejM
	 HtB/IPeccUKjmgPPLFFDnJQVfn9438oPZSXH8rU7kiE8mCiGA9EQZzPaFVOLhS4jydDKD
	 KsDtHjkaG0raFhFbcCCCNe46alK9m+ZrKpxlh1kyCkcHU4t2e26Whcpvadf7+5yfOTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797779881;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Received:Received:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type:X-Smtpcorp-Track:Feedback-ID:
	 X-Report-Abuse;
	bh=E16T80/qcBKAOEGKytR4ts4CxvBBeOUQn/mOOP3uzoI=;
	b=L1pBTPEnjMt6GflMnzHI/OqAkzyr+C0fJ8nTavXg/flEzeaUOis2/+Tt73kdov88pBAd
	 7dnz4aAGiGJrzljB4QB7GdVqazfipHLFe7BcPCmgfCpI2eqU9n0gY5obExfGFkSfeZw/G
	 ctWOf3rCSHGvceDHO7uxK6AUSCCENrJi2xW9l5aWdKCg3WVN93z5Y3vvng9b7YIi+K6dH
	 NyWbbo0WVurji8gvHwJQ6n008H++L2styfWJuBYePugKElprhq0+KqjXHgK1VXOYhMv44
	 vaPaUvyJ34r85ybE8A5ld8MhuDu6m23MojGf2bdZFyryhZRsknZu4F8d6HAgw9C3cbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dilluti0n.com;
	spf=pass smtp.mailfrom=em840244.dilluti0n.com;
	dkim=pass header.d=smtpservice.net header.i=@smtpservice.net header.a=rsa-sha256 header.s=mi0c40.a1-4.dyn header.b=IJ+JIS2h;
	dkim=pass header.d=dilluti0n.com header.i=@dilluti0n.com header.a=rsa-sha256 header.s=s840244 header.b=antwJqvV;
	arc=none smtp.remote-ip=43.228.185.178
Received: from a1i434.smtp2go.com (a1i434.smtp2go.com [43.228.185.178])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C955606A31A
	for <linux-usb@vger.kernel.org>; Sun, 20 Dec 2026 15:18:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C955606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dilluti0n.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em840244.dilluti0n.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=smtpservice.net header.i=@smtpservice.net header.a=rsa-sha256 header.s=mi0c40.a1-4.dyn header.b=IJ+JIS2h;
	dkim=pass (2048-bit key, unprotected) header.d=dilluti0n.com header.i=@dilluti0n.com header.a=rsa-sha256 header.s=s840244 header.b=antwJqvV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=smtpservice.net; s=mi0c40.a1-4.dyn; x=1797780781; h=Feedback-ID:
	X-Smtpcorp-Track:Message-ID:Date:Subject:To:From:Reply-To:Sender:
	List-Unsubscribe:List-Unsubscribe-Post;
	bh=E16T80/qcBKAOEGKytR4ts4CxvBBeOUQn/mOOP3uzoI=; b=IJ+JIS2hjKdkVOR3brn5+XPYj/
	diYCICpp/t/vBWA+muZEOwQ37zKzM2YBfw+uPsjhz0lGLxQ73Z/oQ23l0AzbAw8lEw4sneEnL8nJg
	f6cq11um8llZ3H4c34Ykfur/uFWW+ZZxL6JFKrZZgZqceba6dq/tSCMtZxYQ0g6nMMQt2Ugn7Eo8s
	2VXUYMrXSqZLKMP6Qgzk5c3hy6myqvvUxgsSlVihascFra7r0cAiaOFLoKZkvUGmo2huzZDE6lop9
	z6WGY3hDIY28UqaOdfwJV/QM5VLoKBPCjv6bncr0eRd4D73ov1FSdNoGedTx/jD0Bo5/hmBUrg3FO
	jzehXazw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dilluti0n.com;
 i=@dilluti0n.com; q=dns/txt; s=s840244; t=1797779881; h=from : subject
 : to : message-id : date;
 bh=E16T80/qcBKAOEGKytR4ts4CxvBBeOUQn/mOOP3uzoI=;
 b=antwJqvVtQ2SZOZo20Y8bbtWGCkALFd7cd/0Jwp9Vn6v3RDevzjm59/eUvnq2ns4q6M7Q
 wgp5g7m8l2SkI6JPQ94wacxq73WvPsa0QPKUq+viNS1hzxRWrDISe5QoFqCOBkEuW6up7wo
 TsJuXZ3A2psufyXfwG3D2OM/IWlma+ls726r3QdWxTCxYDw5UD9yoP0r5yIaTpzIpbUjmPF
 S0zsU/PnM/EmfYvD6bQZCXan9K7ZFRQNrlEnYEnoYhV89uyshehYZq1E8wthurNGWrbAkGk
 /djzyNyL+p2Ag95BEzSmPkW8aVubjxkzZdk7q6am+MMDm8UiJSnf9gbb54MA==
Received: from [10.173.255.218] (helo=SmtpCorp) by smtpcorp.com with esmtpsa
 (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
 (Exim 4.94.2-S2G) (envelope-from <hskim@dilluti0n.com>)
 id 1xfIfP-bD9dSd-7I; Sun, 20 Dec 2026 15:17:43 +0000
Received: from [10.40.244.132] (helo=dilluti0n.com)
 by smtpcorp.com with esmtpsa
 (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
 (Exim 4.100.3) (envelope-from <hskim@dilluti0n.com>)
 id 1xfIfO-FnQW0hPr3Sf-9Bjz; Sun, 20 Dec 2026 15:17:42 +0000
Received: from localhost (<unknown> [10.42.0.2])
 by dilluti0n.com (OpenSMTPD) with ESMTP id 65dba706;
 Sun, 20 Dec 2026 15:17:35 +0000 (UTC)
From: Hee-Suk Kim <hskim@dilluti0n.com>
To: Augusto Caringi <acaringi@redhat.com>, linux-usb@vger.kernel.org
Cc: mathias.nyman@linux.intel.com, rishabh.jain1198@gmail.com,
 superm1@kernel.org, gregkh@linuxfoundation.org, philipp.plocke@delta4.net,
 Augusto Caringi <acaringi@redhat.com>, Michal Pecio
 <michal.pecio@gmail.com>, Niklas Neronin <niklas.neronin@linux.intel.com>,
 regressions@lists.linux.dev
Subject: Re: [REGRESSION] xhci: poweroff warm-reboots on AMD B550/Cezanne
 since "usb: pci-quirks: always assert xHCI OS ownership"
In-Reply-To: <20261211194613.1558106-1-acaringi@redhat.com>
References: <274036b0-4913-4082-a548-da9d9289ef1a@delta4.net>
 <20261211194613.1558106-1-acaringi@redhat.com>
Date: Mon, 21 Dec 2026 00:17:35 +0900
Message-ID: <87pkuwoub4.fsf@dilluti0n.com>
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
X-Smtpcorp-Track: Hqdy9lvv3KE9.kPdXGbN85PKC.50YhHQpjTTa
Feedback-ID: 840244m:840244atORciv:840244sV2hG-vkci
X-Report-Abuse: Please forward a copy of this message, including all headers,
 to <abuse-report@smtp2go.com>

Hi,

Augusto Caringi <acaringi@redhat.com> writes:

> Hi,
>
> We are seeing a related but different symptom caused by the same commit
> (555040535119) on AMD B350/Zen+ hardware: a hard boot freeze immediately
> after the bootloader hands off to the kernel, rather than a warm reboot
> on poweroff.
>
> Affected hardware:
>  - ASUS PRIME B350-PLUS (BIOS 6232, latest available), AMD Ryzen 3 3200G (Zen+/Picasso)
>  - Also reported on ASUS PRIME B450-PLUS + Ryzen 2400G
>
> Symptoms:
>  - System freezes completely right after the bootloader; no kernel output at all
>  - USB keyboard loses power at the freeze point
>  - Alt+SysRq+B is unresponsive (consistent with the CPU being stuck in
>    SMM, which masks NMIs)
>  - Requires a hard reset to recover
>

Adding to this, ASUS TUF B450M-PLUS (BIOS 4622, Athlon 3000G, xHCI
[1022:43d5] and [1022:15e5]) also has a similar freeze. Details:

    https://lore.kernel.org/all/87tsk8p0tc.fsf@dilluti0n.com/

If a reworked version of the original change comes up, please Cc me --
happy to test it on this board.

hsk
