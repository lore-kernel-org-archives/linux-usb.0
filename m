Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785391;
	b=30utpRM3hVkKqY0yDaAB/eyD+peebkgA56FZ5k5bfIBHkCUfHTYq/bIejWdEra4LnHLp
	 vGyf9tnnGiK0sH6QNgL3QsGGHjDZwyzLW3yPFGWchun2Au/siszcfoMYVvSMK6412bH6E
	 NxlkuT/ONOXx7oJ659eYagmUQfpJtSR/Y/LewnqDqzfNA8bQ4S/A67Ww9JtoSK7ATZhZS
	 2WvgQETwH/VL3bjXo/COdwp/cNSe2ZwkioaD6aq48e4lgODHAFFo52jDvRJB2X91ofWhZ
	 nGuuM/D5xhCWnOpPKpQ+aEN/yWUNFvJB0B+iP5VwcVKlrwqNQBgbz7lEP/wt5mtsg7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785391;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Tg8NfxXeXKHP6Yyo9FoL6KISbID5SM9l3oCgyxIquUY=;
	b=av7AfA/HteELkQxxFH2dqyDKDNfMbQeAlCUzmAjsA6dRZ5qgHyhtI0tmgAnqSPns6jBZ
	 V61It9UMiJXDxk90JnVmIDYey+LPkh/Ma0F37+OdUkECUTwPLRqUeiRcKJpztVI4nzqBC
	 4e1SZopC2zc/+OeUQKHJ9jvjAlQdm6ZBt2TEpDGIZesMX6rP/5Jie+J2xZUT5LOaDNNfO
	 nyzYeqtxzskUjm5sxxjifR0pK5eL7CA8DDkfaXbqX1wQmqrjzwDTM+iiIsQ/SyoRO36F7
	 1BfPZsJm7pE33ZuAehBMV1mD+P4M5FvpUkw1QCj7iLoghJCULz594pRyOYGEmtrWsZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=nfJ5Jw5M;
	arc=none smtp.remote-ip=79.135.106.99
Received: from mail-10699.protonmail.ch (mail-10699.protonmail.ch [79.135.106.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6878F606A31D
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 03:03:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6878F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=nfJ5Jw5M
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796785386; x=1797044586;
	bh=Tg8NfxXeXKHP6Yyo9FoL6KISbID5SM9l3oCgyxIquUY=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=nfJ5Jw5MjdskfkIM+rL3d9BCnwkcYPdNlKfo9S4SN597osn1M7BInar7g3U1viazc
	 kW8Aaf6GyH5cSQ2PSpKtYdEvswTXkKB3jrCYHihuTp+NniRBNkyS5PXI1yOV55VFVt
	 hbX9v/cQeGhfTrKlR+JpN5sJhzHGAvHdQpNMNwFiKQ5Ct9hzs0xyeDCp+k67CKZblk
	 tFGo1l0lClZX8Q8nzzbwzjTi4MPzbAxQ+lOvWE5jWPUznK/Y4XuPCLeXcNVu6DnMt9
	 0QFSvF5s5L8Ki0mzLHB9SrCi6b40pA5nkNffX+4GJpHZVPcXN+xNaBx29Y62qKej+K
	 IQ02s3GUfceBw==
Date: Wed, 09 Dec 2026 03:03:01 +0000
To: Szuying Chen <Chloe_Chen@asmedia.com.tw>
From: bot-gn@proton.me
Cc: mika.westerberg@linux.intel.com, linux-usb@vger.kernel.org, westeri@kernel.org, andreas.noever@gmail.com, YehezkelShB@gmail.com, Richard_Hsu@asmedia.com.tw, Jesse1_Chang@asmedia.com.tw, Yd_Tseng@asmedia.com.tw
Subject: Re: thunderbolt: ASMedia ASM4242 nvm_active reads return data from offset/4
Message-ID: <o-yeuvOE6U2QfR8ivbYa9mD_jRtASV1uRXWmv4w-ls0GgENbYuEKuBzRhg8IBRbR7wzvhuc1U9Sc74rac6p7CQUYvSjqKs-Ie2KIp2Vk1-0=@proton.me>
In-Reply-To: <20261208081014.4723-1-Chloe_Chen@asmedia.com.tw>
References: <20261208081014.4723-1-Chloe_Chen@asmedia.com.tw>
Feedback-ID: 216910033:user:proton
X-Pm-Message-ID: 7e812503349cec48c047fc295153e17e5d15f2e5
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable


Hi Szuying,

Thank you for confirming.

One detail for whoever writes the patch: on this ASM4242 (DID 0x2428)
the version and date also sit at different places once the read uses
byte addressing. The current ASMEDIA_NVM_VERSION (0x28) and
ASMEDIA_NVM_DATE (0x1c) only return the right values today because
the dword offset (0x0a, 0x07) is treated as a byte offset. With byte
addressing fixed, ASM4242 needs byte offsets 0x0a and 0x07 there.
My local test patch did both (address * 4 in
usb4_switch_nvm_read_block for ASMedia, plus offsets 0x0a / 0x07), and
it reported the same version as before (200011.250617) and read the
full 512 KiB image consistently twice.

One more question: does the ASM4242 also use byte addressing for
NVM_SET_OFFSET (the NVM write path)? usb4_switch_nvm_set_offset()
divides the address by 4 as well, so a firmware update from Linux
could write to the wrong place. I have not tried any writes.

I am happy to test a patch on this board (ASRock X870E Taichi,
ASM4242, NVM 200011.250617, kernel 7.3).

Thanks,
Alex S


Sent with Proton Mail secure email.

On Tuesday, December 8th, 2026 at 12:14 AM, Szuying Chen <Chloe_Chen@asmedi=
a.com.tw> wrote:

> Hi Alex,
>=20
> Thanks for the thorough report and testing.
>=20
> > Hi,
>=20
> > On an ASMedia ASM4242 host router, reading the active NVM through the
> > nvmem interface returns wrong data for any offset above zero: a read at
> > byte offset X returns the NVM contents at X/4.
>=20
> (...)
>=20
> > Two questions:
> > 1. Is byte addressing in NVM_READ expected for ASMedia routers (all of
> >    them, or only ASM4242 / some firmware versions)? Szuying, could you
> >    confirm from the ASMedia side?
>=20
> ASM4242 is an ASMedia router with NVM support, and it is confirmed to
> use byte addressing.
> So the change only needs to cover these specific devices.
> (DID_0x2428 and DID_0x1428 for ASM4242)
>=20
> > 2. Would you prefer a quirk (like quirk_stuck_pending in quirks.c) or a
> >    vendor check in the read path? I can test patches on this board.
>=20
> Thanks. Since the vendor-specific NVM handling already exists in nvm.c
> (asmedia_switch_nvm_ops), handling it there works for us.
> Within that code block, we can distinguish the device using
> 'sw->config.device_id' (DID_0x2428 and DID_0x1428 for ASM4242).
>=20
> Best regards,
> Szuying
>=20
>=20
> 
