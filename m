Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.133
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798004422;
	b=0CVzBLWM9L8Jp5yZvWO9DuU03spQBhfOz0tAwaXkZCnQGvKpeoDJsxgTwCny+SI34Zxy
	 o7CML3NQC9RcD06FtiqySGg/zbkK6wDpCKE26irLdtSyplAuDDj820iCceJZJ8bpIrYka
	 JHYIEhFkgH+E7LfMkrTjX+g3y+uQFfs4ltwcOZWZcJngOvwIYtE7rL2Ob1UdjfWuUbU1x
	 5OspWYFv5Qj48J/Zn9vD7CfeBNOEOyKEzbr4UWVdeiX7rlK84pVjmFbua6zaCRXdgU+nP
	 oK9ettN9psPkNu/Ksjycac68ssEUFcCSbqcDxjfrVxQ1YqmdDCTiFwm7NO7Yp/FOdHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=12vIi/AGMkZeyyXpzFb6mwIPAjUoC3xhn4L1soa7b6U=;
	b=dv8jsGnXKNovytKrpD+5DViTfTZH3bWxjBm+z2iJ0g5QqoQrmUUyxVJt3cBiDAmTAeVW
	 TEFBblo9KLLfEL7FEkntX8ekbpOwkQyrfAVTCWyey9DOWR9uh/m7ACyP1VBdV//7edmFn
	 0RVfmagDCjw13AeSGClj2gkaY6efgvpp9d6nRB2Vkk3oERtWmPK3ukVkoVJQlPa+3bglT
	 pCy4tXE/MeKeQ4rR2Xqo+xF0qj/RgwUdeS4wbiTRFc28pDc0f5/xlxTyw/GtHlWjxaP2P
	 DbAKeCVQ0CypzzhI5KGoAe2AiPuKn8rmPpEmq518wIIria3+IcmfdsMmcSmYJ+I9pRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FiJU9WRS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.133
Received: from mail-ej2-f5.google.com (mail-ej2-f5.google.com [74.125.228.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B8F1606A31A
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 05:40:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B8F1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FiJU9WRS
Received: by mail-ej2-f5.google.com with SMTP id a640c23a62f3a-c5582d80c51so85323166b.1
        for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 21:40:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798004421; cv=none;
        d=google.com; s=arc-20260327;
        b=fW2GFKdNGoxzUoF6m0n3URMVJj6hcuEfizPX6Ytnd8QGf8kcT0jUgtZZGyHrHd0O2x
         gLH506Y2ce6m9ksCbcsnb5eoTjcI2uJuVl1lxBugqVRETPt7bqvzi+BEeAckOUoMpBpR
         xm85jz9+vwukdLdOAed8UPWd697pbJfnCsQc440ftJtypoKOw2gPyI0yczLGd/sR0RSc
         qNGLLdyvTIiKiVk8q/+JMLk3IqGqSxLcLAcU4v69SlE5mhWCFfycqs5GTSd7hk698Eg2
         yDsjqR2Q4EALbb3N5dxKY2DUEpnEZ/TKrtMIA3ecC9S7mdsj/epMhCmv//c55mky9AKe
         mKPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=12vIi/AGMkZeyyXpzFb6mwIPAjUoC3xhn4L1soa7b6U=;
        fh=u4zEVaX4SqZzSi+DCtEKBoT8ZCKwSUrOMWGkxELDsoc=;
        b=XES8IR7FukXSU7drunUtJjKHm/v6l/DEbHXgySAdvPvIapogCUzffvDEmWNot6bH3v
         /+QKJ224IjP67jVYFllLRnSK80KhH7lg/XJAUhBh+v4aHXS8Adp7gCN8gKEkYnQ8zm0A
         QQok0xISXEljxdoMSvJlbrGpt6TgtErV0HCKU8PaHM7ncxaZD+WofY1gkRBIcRlxkf2a
         UoMqr+figmYfhE8G9Znta8VOcW61hohUXFIDV38VVVfrBx3AadpUI8rWYZg3YURS15Bb
         u/uRMVk0yhVupqpOxPyFw+DBUumitr8BdFI8CDrqQDP8q3CeMjCNn+T5JXsfgPp1+n/a
         wZBg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798004421; x=1798609221; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=12vIi/AGMkZeyyXpzFb6mwIPAjUoC3xhn4L1soa7b6U=;
        b=FiJU9WRSFLaQXDddC0yXGiWCxlKvZ6g5ZM6jd3V/aqpGcFdDt39T9lqBZ7tCM/Lc65
         jLG21oHpWP3h8kJXSTcZboxpNU0PjjvngQY1rM+hZUWBNxxeeAxq+NmoWjXbii8jaN3k
         1B47pNxVViDU2Ao9bViYoBMGMDpj9UkTmCEuAKCcHeUdifp2BLOQIa5P/aAajqac+f4D
         bw+FwFHy+DYMBhTmxTLvMz4LqsgdCOWv9NrgVfxVces4E4c3oQwv86lhBnrEW6Ss0w2q
         HywbNaPZ3h15h0YpEQ8PucDk4gsRjdpi4y3LwoBZTRVBQ9E7olRVxsu5dTvJroTLPTbi
         oRkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004421; x=1798609221;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=12vIi/AGMkZeyyXpzFb6mwIPAjUoC3xhn4L1soa7b6U=;
        b=iBBjgpzFImaScYBfJZ5zaP7JYwhxxVeG2xRf6DDBBxYFj6bPnjff7caPztOYoeaJNd
         zow49MPwlfUrcREcRmWiJHvBlu2wISnZSt+OF/N5ZvV2J1MlXjbGgQcny1j81LvSTrds
         t/5+wq3t5ciU4FlPR1V2oXD9aA/La77q1infleJlwbJJWpl1ICWX4vO8j//qbHCrqCwW
         mADuoEbTo/puqSJleGEroumDItEDhOJAXiNFUullFTMBJf5RYx60ER1LGSZsbQ2IPWrB
         KemhoJYdHZ1jJb8WI85Wf6cZvAk+ae0qPbJ6y8zeW8b3cfS/uJmBe7rIISTqyX+4KlEl
         CFHQ==
X-Forwarded-Encrypted: i=1; AL+hErE2NGFPrNxO+Tyrc/vijHHRd+PcHHsJqeimhu19sotsb8/83X3jez72A9YEVgMLdJNsQRrjlDmT4cM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEO8Q3QGU5RUiMIOYy0TYAIBPvrapU1HZIDgqgGdb3qUU7+Yhve
	QgoDld3/XDLgzIkLVfpcbG154nMp4ROYlYDfyvmwC80Otu0KkrqnPRLpf9PlQKg6i78acWI+Y8Y
	qCJEiNgk+snPCWQtI8lrKWvj5jg0ZiZ4=
X-Gm-Gg: AZFdTZfTCg+UneekXJAk3UdA5VB1hCisLG6Hc9k9vHuoYm9koKioyR/ttlWukkA92uK
	fk4zDjCnapaPqY88MFquxD7gJoMl1xOSq8mUbWeeEbnQADm48VaOVLDctssQcNE5qKXf8+zNran
	V5mkWQ9W/fUb+Orr/3awq1TH4GicjXnZLDUjuTo11yTNuTXiDQslc/ltjxnDNJsdgI3H3xaKBIn
	Ny/o/RIERe5raVAMLYqa/xaXU2TxT3gPHhIL9MX5Ufy9FdJsjE/faaB5xwTuIiiYAj9KMfpWXGX
	oc5d8xBiUzpTPjrriSm938KHjw3CfO++aOHFiYf2vvcDyaXFdNgFu3OQwfMwWcjWcyqSDnwqqsm
	dep2hxHVEA1dWiA03Ak1f/3nlTn7cCAa5KXWqdNKtdlNj3TIg3RXHNdOomP291N9LstZwQTMB5j
	d4sXdwotlnXwJkKqFIZQq4ku5d+yf508p6puH1P2BRXKwvrLbc
X-Received: by 2002:a17:906:9c93:b0:c51:c6e1:3cf4 with SMTP id
 a640c23a62f3a-c59ea5ff5b2mr300701966b.6.1798004420426; Tue, 22 Dec 2026
 21:40:20 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221091547.GC167635@black.igk.intel.com> <CAKj1K6FV=EPGMfzpTozmQ1WXDkinLVtpfHE=MH3H8CH-K8hPrw@mail.gmail.com>
 <20261221132843.GD167635@black.igk.intel.com> <CAKj1K6HqWQEDTWqQE8YxcfOSVymoUtpvN36bQzu4ra1ViK4tsA@mail.gmail.com>
 <20261221152439.GE167635@black.igk.intel.com> <CAKj1K6FHA0PhqhxLitBRUkSe-0RKX20kU9hN_=jkaYTmpjdyOw@mail.gmail.com>
 <20261222063210.GF167635@black.igk.intel.com> <CAKj1K6EPk_SCDb-EZ40bhiZagAu51DNwSgyj6c5tiZrw0aASPw@mail.gmail.com>
 <20261222072834.GI167635@black.igk.intel.com> <CAKj1K6GUVdzc3Eu5FXR1O0DMM0824wKoHj3FT=6-apj-GDvzOA@mail.gmail.com>
 <20261223051337.GK167635@black.igk.intel.com>
In-Reply-To: <20261223051337.GK167635@black.igk.intel.com>
From: =?UTF-8?B?5YWo6ZaL44K544Ot44OD44OI44Or?= <zenkaithrottle@gmail.com>
Date: Wed, 23 Dec 2026 14:40:08 +0900
X-Gm-Features: Aa3M54qQBA3PqZr4-kSTAnYrdXnU2sbT-Ubix5wnOMoG-r5W5tvWaP0RibcCoro
Message-ID: <CAKj1K6HtGCTr9PA0WmHeYYsbz_rt11__yC9_XzSntc41jPy9qA@mail.gmail.com>
Subject: Re: [WARNING: UNSCANNABLE EXTRACTION FAILED]Re: thunderbolt:
 host-to-host link does not come back after replug on JHL9580; delaying the
 retimer scan avoids it
To: Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: Mika Westerberg <westeri@kernel.org>, andreas.noever@gmail.com, YehezkelShB@gmail.com, 
	linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Mika,

> I guess same if you toggle link disable (LD) bit with the Gen4 link?

It is different, and I think this is useful. We toggled LD (LD=3D1, 1 s, LD=
=3D0)
on a healthy Gen 4 link between the two hosts, 24 times, without touching
the cables:

- No early unplug on either machine, 24 of 24 links came back.
- 10 of the 24 were with the normal retimer scan and no delay, as in the
  stock driver. The retimer reads completed every time on both machines and
  the sideband did not get stuck.

When we plug the same cables by hand between the two hosts, the early unplu=
g
has come every time so far.

We also counted our loopback logs from Dec 19 again (stock scan). Of 16 plu=
gs
by hand, 11 had the early unplug and all 11 ended with a dead port; the oth=
er
5 had no early unplug and all 5 came up. The 4 LD toggles that gave a plug
event had no early unplug and came up.

So the early unplug was only there after a physical plug, not when the same
link is retrained, and the sideband only got stuck when that unplug came.
That seems to fit your PD theory.

One small thing: in 2 of the 24 toggles the LD=3D0 write did not stick
(LANE_ADP_CS_1 still read 0x1c14401e afterwards, no plug event). Writing LD=
=3D0
again brought the link up.

> I would rather get the root cause of SB getting stuck fixed. Even for
> host-to-host you may want to upgrade retimer firmware or run lane margini=
ng
> so SB access is needed (and there is nothing in the spec saying it should
> not be done).

Understood, that makes sense. We will keep the skip only as a local
workaround, and we will pass the result above on to the vendor.

Logs:
https://github.com/zenkai-throttle/ms-s1-max-usb4-hotplug/tree/main/logs/ld=
-gen4-20261223

Thanks,

2026=E5=B9=B412=E6=9C=8823=E6=97=A5(=E6=B0=B4) 14:13 Mika Westerberg <mika.=
westerberg@linux.intel.com>:
>
> Hi,
>
> On Wed, Dec 23, 2026 at 08:05:18AM +0900, =E5=85=A8=E9=96=8B=E3=82=B9=E3=
=83=AD=E3=83=83=E3=83=88=E3=83=AB wrote:
> > Hi Mika,
> >
> > > It is possible that the same unplug happens but it goes unnoticed bec=
ause
> > > at the moment Windows does not access the sideband.
> >
> > That fits what we see on Linux with 80 Gb/s cables. With the retimer sc=
an
> > skipped for the host-to-host case, the early unplug still happens, a ne=
w
> > plug event follows about 165 ms later and the link comes up by itself: =
9 of 9
> > plugs so far, about 1.5 s from the plug to "new host found" in the last=
 two.
> >
> > We also tried the skip with the 40 Gb/s cable (Gen 3) today, one run. T=
here
> > the unplug came 48-50 ms after the plug and no new plug event followed,=
 so
> > the link stayed down even though the driver did not start a retimer sca=
n.
> > The ports were not stuck, though: after changing back to the 80 Gb/s ca=
bles
> > both links came up without a reboot.
>
> I guess same if you toggle link disable (LD) bit with the Gen4 link?
>
> > So the Gen 3 case looks like it is below the driver, which points to th=
e PD
> > as you said. For the 80 Gb/s case, would it be acceptable for Linux not=
 to
> > read the retimers of a host-to-host link on hotplug, or is that access
> > needed there? If you ever want to try something in that direction, we a=
re
> > happy to test it.
>
> I would rather get the root cause of SB getting stuck fixed. Even for
> host-to-host you may want to upgrade retimer firmware or run lane margini=
ng
> so SB access is needed (and there is nothing in the spec saying it should
> not be done).
