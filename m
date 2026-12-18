Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.134
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797630007;
	b=ztfSm161F2+4lW9NBF8Lo4Uvd5YGQTVvgIIoR0E061XaXu20ZhnDtDGXutfTDFfaKgxn
	 NBGWAPcwOiwACzpJd6H1vMn6fLxgS9YIR1MfwGSQmwklCuQn9t6OrXPrhpcL+gWj2wUvV
	 EP61sdGesRnaixze4lSC5+RLNwf009LhJ7NPbTseu0C/86veYb5BRVMgtIE+9/s28iP94
	 ihGn/lo7U59Btd/P0LiOneqiJ/taVp6DS8n0adJr/PomLu/56PTEBip0Pn63pn6HIssoK
	 VqcAZ4716fALhmatC3RgZj6RYsGGSCqg4tUWRuppXH4jC7yo5ZVlMgN5Ydvdw/h9bxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=q/THdwgyG8sEP4RaIN6gjd0Z9DHvw/aiminUt6vZlMk=;
	b=4DLD3DgmwEY3Pl2Dy05B1Y9aCdXOM6eVB0T6p3EBWwLQ7jgXT+iV2m9Yb5dZM78F7QdZ
	 FJsjAKg0oFrAQ1pGYHBQjtBcNCZCUjEdKdXx+PVId1I46hO33cg7fhi3g+fkEGw4dMIC6
	 eane+Zu3NW2jFcffh2F0r42+u3eaZJ3hmcVrUJpLhEkQrRu69ZepODTrioHxMb82if2Cz
	 LxntEkrzdSjx601WHDTzuF2XD1BvKdSBRJKLMO/M/VefVWS+7xW29CCjziINpIOJjvS9P
	 mMIXDtJQ5lyijfeUGF24nrKStwP4Qmltkzg3K8dvwf50/JsYJaIEhTHicvxxsw+p0Aw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NwpA4dg+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.134
Received: from mail-ej2-f6.google.com (mail-ej2-f6.google.com [74.125.228.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1117B606A32D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 21:40:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1117B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NwpA4dg+
Received: by mail-ej2-f6.google.com with SMTP id a640c23a62f3a-c557c2960aeso138428866b.0
        for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 13:40:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797630005; cv=none;
        d=google.com; s=arc-20260327;
        b=WR5hKYLajI0me4v/+4upwi7czg9/DCtqe3/Kk8JqVTeUvEMQf3wxcRQahlM98iE3QX
         rc2u27Ovs6hDx/iWipGJgokTzmUBAPuCV99tcd3YKahtHwi8zAp2ObFGVO+2r/5YtBIb
         NGaPtFmb+vRNCeUfZgd2A9sIHialzN6EFY/kMUrXyhdhOOqeACenVRz9Uy2ZI/DNEbfb
         4WVoVfWrTwH4oN0QHtYQ6TEZAdlqcVkT/Ct1t+LNbUphkUWaQl/BIcqokAFgn9ctOIv1
         GtJk80/MYPpc83UQdTIEUGQxn8ZhemAjjvdd8c6D6ZAnHwtEPSjrMl2NxpvkQYG0Gxyg
         qStA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=q/THdwgyG8sEP4RaIN6gjd0Z9DHvw/aiminUt6vZlMk=;
        fh=9pD3jTTaUBdbCP1iU3lsfRC+UDED3/C88DFNfnFNxCs=;
        b=k/GB3ALnYUtTPA/777wEWMctE7pSS4YIQE1iXaMF7ve2ed43j+APXa2muXyR9EkwOo
         HqHac0UhMgCE44m8QcsU4QPp1EdqrY/+GuGTM3l6AQHrzbyodlDBqNDuu7PqTpwstTxS
         zqpZOwO/6FITaBvGmZxgV+XERvuJQYeiz05eYJ1qT3JpPY9+WwQcIBeUp/ZEZsLRLzgM
         qYIUz8glgUO0EA/WJtSLs856Mxoz1HvA8gtrCozRb9N/OgMBA8IauYMt1vnIBXpT7DoQ
         gGaTUWCEgPmfP8BaQm4K1Hn3b+L3+RrhlzRAPyhJKFCicgmnXSGezUxBLOZnjkxxEP5y
         gOBQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797630005; x=1798234805; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q/THdwgyG8sEP4RaIN6gjd0Z9DHvw/aiminUt6vZlMk=;
        b=NwpA4dg+xn2FUlb5RsEnOy6lx5F71dE6TmHC5ukdTpgCWwWGQWTixfDSopNNKUhQPs
         zzYyQthCQEdUgsTn+iBeZcX6EWppHYgz9gH4n8rdaIWiwPtbUL5Glrz+MgxL3M4fcq+E
         Cn6NKed+gQ+40GNAKC+0gB6i3MR3yMxGR5iz+50iQR+JwkfyexQvHsQ388/ODj+Vlesw
         M5jS4uhaP4G8B7gJTvlyYkAxgjVWxI37UkxW+nhd6lle1BFCCjBQEWmwZzT4vyZeP1a4
         xKN41LFMFKz7mrRLfUil0phpmHDqkvi4PjQzPmxoQ5ktKOKQ30IOSjMnPM0qHPEJHlGT
         5J/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797630005; x=1798234805;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q/THdwgyG8sEP4RaIN6gjd0Z9DHvw/aiminUt6vZlMk=;
        b=UZNOb2PKFo83WrxzgCQWhMz5giWnkQsx3WreCMLVXmiuWj4rEe1uygbnVpFYZKVnu3
         zEUIm6CjDCLXlI6uPw+vRCqEVIc5HZw8wJ3iZ0G2EaG60tkmH4y1IJhvu9tutglkn1dY
         c+Ic0zDkhv0UdlEKpo1LaOcNEmYnT6UsLkijhXDq4PqM9Y8tSEHlyDTlccqUrTp5MGaP
         T1c8PkC+vX8LLyJrNNPLXneiau5FAnsSOm1GWsI3IZSCcU2eeVdHB/jIZD1MTv0yhiNK
         qNfWgBWtu05RGqW2Alr16TmUFjo6QeQX0s+QLvYXWXKSDJpCkhqSye4Ze+xAuoi5KAL+
         +GOw==
X-Forwarded-Encrypted: i=1; AL+hErEcja0VAxXohVAboH27JoPLsJmF1g0TVhj6kxGY/IRLIeZuTidKU6TOIcA97I99n6walsA2emhUW7Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGaszhUF0IxnASaPtrCEDUh2egWbsu07h1p3f51A7DOqa5MBVBQ
	bDN3Mty99d6c3Pu+clbNMFBRZupFpDDApMz5NnO0eqCwV+WjvCDuBApSkRLaNxYpcxPaWX9QbGw
	WdwfvWYWWi6IQ6GRqXGFlzkpDaUrX+M4=
X-Gm-Gg: AZFdTZe10EpnqRjBU+TtgwB2LGoQhoUfU5+o57mxnzuQFJ6kZwML08sq7RbUgmO9QgP
	p90YxnUkEn9a/nYpHIoWPWydjjsfWApoG1P7W4UygxRpZMthBZ5hsb2pngO0DZ/mnemtPVAxUde
	g2XG2n48kSPZNspWTZas/tfyMxVzHaqH2lsYkfJkBhjn71CHyEWpR+ZDZW7fdFJUKj2GWVTPTuN
	V5cdOV6iYqn7YBcSoVjn737l/6ZZ4Y7ny6o2UCfsPro2imLOvrEep0IpYN6v6dYaHMe0ZmXlMtf
	qthIxjrIXJJj58nnJTIlwlcxisEWRYxKT9hUdrpqDg/j8HghFQ2KE2EfJcnWHiQmSOS0zIgfVSj
	Ws9Wh79dAoVyMgWwHFFb4Bv3xrirB1o+k++0pIcjDDEvu8U0gQoI5Nb6XEV6AtZ7VTVJ0moR8ba
	/Rc2iuUynBQUenUL3v
X-Received: by 2002:a17:907:9405:b0:c56:40cf:dbf0 with SMTP id
 a640c23a62f3a-c598a49c011mr178506866b.7.1797630005018; Fri, 18 Dec 2026
 13:40:05 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAKj1K6HQ-fcEh6v+7hfvfpKSE1-zqkONFkvsRTa0pN-pKXJabw@mail.gmail.com>
 <20261216121328.GL210128@black.igk.intel.com> <CAKj1K6H2qXX=W7D6Spv-ScE_hrwV_TBjTueJS9GLm1qLm3sy_w@mail.gmail.com>
 <CAKj1K6Hd5ubrM6K_ehTBMYYoU+x0Bd5+A7=YQSZFr_p7rL2Fpg@mail.gmail.com>
 <20261217112803.GN210128@black.igk.intel.com> <CAKj1K6Fsn--4qyT6R_1P9_bdPwcF=ER-roq-S6KAL02EKOW8sg@mail.gmail.com>
 <20261217135535.GA2780@qnap.lan> <CAKj1K6FtPeB9SZyBhAE0y-rsjizNUC5pZ3OVhCCRMTHW2m3M5g@mail.gmail.com>
 <20261218082336.GA167635@black.igk.intel.com> <CAKj1K6FVVjDhfLTjR==R1O-EEt6FKjDjYS_gdYcrXko__jWQeg@mail.gmail.com>
 <20261218132643.GB167635@black.igk.intel.com>
In-Reply-To: <20261218132643.GB167635@black.igk.intel.com>
From: =?UTF-8?B?5YWo6ZaL44K544Ot44OD44OI44Or?= <zenkaithrottle@gmail.com>
Date: Sat, 19 Dec 2026 06:39:48 +0900
X-Gm-Features: Aa3M54qF2OvH3IaHbyqndp4gBUrKJ1jjdl0BFttAsQGBW9HpoZTyFu4ukZCCDXo
Message-ID: <CAKj1K6EiFkP6pu_=Fpzvd1fLNhZsu2uJMuP5xdcLyNnrtcPdug@mail.gmail.com>
Subject: Re: [WARNING: UNSCANNABLE EXTRACTION FAILED]Re: thunderbolt:
 host-to-host link does not come back after replug on JHL9580; delaying the
 retimer scan avoids it
To: Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: Mika Westerberg <westeri@kernel.org>, andreas.noever@gmail.com, YehezkelShB@gmail.com, 
	linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Mika,

> I don't see these, did you forgot to attach?

Sorry, they were not attached (the mail client dropped them). The same file=
s
(redacted the same way) are here:
https://github.com/zenkai-throttle/ms-s1-max-usb4-hotplug/tree/main/logs/mi=
ka-patch-20261218
A short reproduction page is here:
https://github.com/zenkai-throttle/ms-s1-max-usb4-hotplug/blob/main/REPRODU=
CE.md

> What if you do: tbset -r 0 -a 1 LANE_ADAPTER_CS_1.LD=3D1; sleep 1; ... LD=
=3D0
> does it revive?

Yes, it revived the port. Stock driver (no patch) on one machine, rear port
0:1 to rear port 0:3, booted with nothing connected. The first plug left bo=
th
ports dead (link=3Dnone, adapter state 1, PORT_CS_1 =3D 0x00000000, "no swi=
tch
found" and "is unplugged (state: 7)" on 0:3). Then:

   LANE_ADP_CS_1.LD=3D1 on adapter 1, 1 s, LD=3D0

About 0.17 s later: "0:1: hotplug: scanning", "link is up (state: 2)", the
retimer read ("disabling sideband transactions", "no switch found" at about
0.3 s as before), and about 1.9 s after the LD=3D0 write "new host found" o=
n
both 0-1 and 0-3. Both ports link=3Dusb4, LANE_ADP_CS_1 =3D 0x4822001e (CL0=
,
Gen 4, x2), PORT_CS_1 =3D 0x03220008. No reboot.

We then repeated it over more boots (8 boots in total; each: reboot with
nothing connected, first plug, and if the link came up, unplug one end and
plug it again after 6-9 s). Two kinds of dead port:

  A) dead after the FIRST plug after boot:            LD=3D1, 1 s, LD=3D0
revived it 3 of 3
  B) dead after a REPLUG (the link had been up):      revived 1 of 8

The first plug itself came up in 5 of the 8 boots (no LD needed there). In
the B cases PORT_CS_1 on adapter 1 was 0x00000000 in two and 0x81220408
(Pending=3D1) in six. The one B case that revived had Pending=3D1 and read
0x03220008 afterwards, so the toggle can clear it. For the first B case we
also tried a second identical toggle, a toggle on adapter 3, and both
adapters with LD=3D1 for 3 s: no effect. Small numbers, one machine; we do =
not
know why A and B differ.

(The distro kernel has CONFIG_USB4_DEBUGFS_WRITE off, and with Secure Boot
lockdown a debugfs file that is writable cannot even be opened for reading,
so tbset could not be used. We wrote the same read-modify-write of
LANE_ADP_CS_1 from a small sysfs file in the module instead. The diff,
the logs and the table are here:
https://github.com/zenkai-throttle/ms-s1-max-usb4-hotplug/blob/main/lane-di=
sable-sysfs.diff
https://github.com/zenkai-throttle/ms-s1-max-usb4-hotplug/tree/main/logs/ld=
-20261219)

> You may be able to check it from the BIOS. Sometimes it's part of the BIO=
S
> image itself so upgrading the BIOS may also upgrade the PD.

Thanks, we will check the BIOS versions. Both boxes fail with BIOS 1.09 and
1.12, so a plain BIOS difference between them does not explain it, but we
will ask the vendor whether a newer BIOS (or a separate PD update) exists.

> Okay, I suggest also to try the mainline kernel just in case.

We will. Which version would you like, the latest tag (v7.x-rcN) or the
current mainline head? With Secure Boot we have to build and sign it
ourselves, so a tag is easier for us.

Thanks,

2026=E5=B9=B412=E6=9C=8818=E6=97=A5(=E9=87=91) 22:26 Mika Westerberg <mika.=
westerberg@linux.intel.com>:
>
> Hi,
>
> On Fri, Dec 18, 2026 at 08:58:58PM +0900, =E5=85=A8=E9=96=8B=E3=82=B9=E3=
=83=AD=E3=83=83=E3=83=88=E3=83=AB wrote:
> > Hi Mika,
> >
> > Thanks for the patch. Your hack applies to 7.3.0-1004-oem with one chan=
ge:
> > tb_retimer_nvm_authenticate_status() has no status_len argument in this
> > tree, so I kept the same logic (return -ETIMEDOUT from the status read,
> > retimer_is_last, retimer_is_cable and retimer_add and bail out of
> > tb_retimer_scan()). Everything else is as in your diff.
> > Setup: one machine only (loopback), rear port 0:1 to rear port 0:3 with=
 one
> > 80 Gb/s cable, booted with nothing connected, tbtrace enabled, then plu=
gged.
> > First plug after boot: the link came up and stayed up (both ports Gen 4=
,
> > x2, CL0, PORT_CS_1 pending =3D 0). "disabling sideband transactions"
> > appeared about 200 ms after the retimer read started and "no switch
> > found" at about 300 ms, but the XDomain was found about 1.5 s later.
> > No unplug event this time. I cannot say whether this is the patch or
> > whether loopback simply does not trigger the drop; the stock-driver
> > control is below.
>
> Okay, I suggest also to try the mainline kernel just in case (although I
> suspect it changes nothing).
>
> > Unplug one end, plug it again 6.6 s later: failed.
> > 0     Hot Plug Event (both ports)
> > ~1    reading NVM authentication status of retimers
> > ~92    Hot Plug Event (unplug) on 0:1, ~95 on 0:3
> > ~500    0:1: "no switch found"
> > 0:3: "link is not up (state: 1), retrying..." x7
> > ~1230    0:3: "is unplugged (state: 7)"
> > Afterwards both ports stay at link=3Dnone, adapter state 1 (Training).
> > So the unexplained unplug also happens without a second host.
> > Registers read about 40 s after the failure (the same values about a mi=
nute
> > later):
> > tbdump -r 0 -a 1 -N 1 -vv PORT_CS_1  -> 0x80120408  Pending=3D1, Target=
 2,
> > retimer index 1, No Response 0
> > tbdump -r 0 -a 3 -N 1 -vv PORT_CS_1  -> 0x03220008  Pending=3D0, No Res=
ponse=3D1
> > tbdump -r 0 -a 1|3 -N 1 -vv LANE_ADP_CS_1 -> 0x4822001e,
> > Adapter State 1 (Training), Gen 4, x2
> > So the pending bit on adapter 1 still does not clear.
>
> What if you do:
>
>   # tbset -r 0 -a 1 LANE_ADAPTER_CS_1.LD=3D1
>   # sleep 1
>   # tbset -r 0 -a 1 LANE_ADAPTER_CS_1.LD=3D0
>
> does it revive?
>
> > Control with the stock driver, same machine, same loopback (booted with
> > nothing connected):
> > first plug: came up, same as with your patch (so the loopback does not
> > show the drop on the first plug either way).
> > replug after ~9 s: failed the same way. Unplug event ~107 ms after the
> > plug, "disabling sideband transactions" at ~604 ms, "no switch found" a=
t
> > ~1.10 s, both ports link=3Dnone, adapter state 1. PORT_CS_1 on adapter =
1 is
> > 0x81220408 (Pending=3D1, retimer index 2) and stays that way.
> > So with the patch the scan gives up earlier (~500 ms instead of ~1.1 s)=
 but
> > the port does not recover in either case; one run each, so this is not
> > statistics.
> > Attached (gzip; MAC addresses, UUIDs, serial numbers, router UIDs and h=
ost
> > names redacted, UFW lines removed; times are seconds since boot):
> > dmesg-patched-first-plug.txt.gz     your patch, first plug (came up)
> > dmesg-patched-replug-fail.txt.gz    your patch, replug (failed), full b=
oot log
> > trace-patched-replug-fail.txt.gz    tbtrace dump -vv of that replug
> > dmesg-stock-first-plug.txt.gz       stock driver, first plug (came up)
> > dmesg-stock-replug-fail.txt.gz      stock driver, replug (failed)
> > trace-stock-replug-fail.txt.gz      tbtrace dump -vv of that replug
>
> I don't see these, did you forgot to attach?
>
> > The replug dmesg files were taken after the replug and also contain the
> > earlier first plug of the same boot. The trace of the first plug is
> > not attached because I
> > drained its beginning by mistake (the replug traces are complete; traci=
ng was
> > disabled before dumping).
> > PD firmware: we do not know how to read or update it on this board. We =
will
> > ask the board vendor and report back. If you know a way to read its ver=
sion
> > from Linux (UCSI or similar), please tell us.
>
> You may be able to check it from the BIOS. Sometimes it's part of the BIO=
S
> image itself so upgrading the BIOS may also upgrade the PD. Other times i=
t
> may be separate.
