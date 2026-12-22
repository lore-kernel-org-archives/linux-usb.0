Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797924273;
	b=Ru2AYTGmM172moFVKuzJsk2ldlAKAP4TIs8n6iBbdUJajDXOkC3pUPrCDAJ12y1XDH6f
	 +1oAKnFGRFGYZ+WVl1t5mpRzppxgEBklCm9AlUJhigqtF0KF5e359aR+tLd7iunF76BWW
	 syrBo8TQDJT2R64pH4DknSW4in0EJJ5TjG1kamCARTS5NkS2HLG5xe/x4fkPbDoQV//MG
	 4Pgxzx0I00wOXPomlOKnXLSW/ofW8fXYtlalS9ZpQswiUEeBG8ASvlazSKBZRryIoEXRL
	 HElkeyPoCm5vG+CUfgac1J+1kP9W3/p8zEyI5Lfy9gQdQs/NVzGdJKOZN0FwlyAk2Ig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797924273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=L9vv0qJPrE6WEH+cfSfRVrBcbLCssdSB7aFPy4qpofs=;
	b=y8XXDa9NtqgSBMGG5Zhw8pILpSb6MJEVPNVMsCGD300f7KVXPd8A7tK/SQrm/KkyHXzq
	 b8BY5DHrjZE0/lI+LiQCkWl1rSdjWpz0846ARcES3rrHuk7BQg9lE/H5KZOqilXksxLNv
	 jlpcmIoWhkRqo/WZaSHL/+3c9Kj/vKxPxEs0avh6zfPyi3ZgRewGBwRBxaX/p9QDUHcS6
	 bd/pnRKcw+006IuIrkuqPbOKajaMmNgGtmyCflK8/C2OleinoKpYw4VyIR6yIvreE1dHI
	 frb7Fvevp6DT0JUCGFIdBbSfhqzuorEjx/1mtY4n8rzFqpdS9MrrWLH+eZ0YXY7RhjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MfvfeS2W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.131
Received: from mail-ej2-f3.google.com (mail-ej2-f3.google.com [74.125.228.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2522606A688
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 07:24:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2522606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MfvfeS2W
Received: by mail-ej2-f3.google.com with SMTP id a640c23a62f3a-c59ebf5c906so15205266b.0
        for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 23:24:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797924271; cv=none;
        d=google.com; s=arc-20260327;
        b=qIlYgzkxtxNE4Sem4bGFbmCSeZ90xIPwB+quaF0ZQ+MW9teGMoDuwmyfPsmQtg3vlg
         r8Tay9oXddzSxzmpXj/xghmTDywrrPv4w4GKMT6QXAd5iAt+UiBi+Y9VnwaBoXAcMtBh
         VKbawDpTUrMLfmGo6SdWufRDjnncz01+a8owHTvps1EXRoTazCGuZoJLJ3InDebDZD99
         f16duFmE3db6d/SkM33viIokEvDTFeiSPSq93kKGTdTeJVkJd5gkLkQK8Q5P92c+isgv
         TGmxuYxSj5EBft/ss5evSImQuAtomZ62DdR09LUNpztPz2/EMy56gbMNxmNxpMBvmOl7
         Tv4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=L9vv0qJPrE6WEH+cfSfRVrBcbLCssdSB7aFPy4qpofs=;
        fh=IecvLNzvVz3zcds5r486XTCkM+T+ciJOqPAEN4HdY3E=;
        b=CtYVIfqnjtHyNitTXLE7+1mMvECLgEr/WgvZTV2aDF6Jv7OaVQU++zkiPyV938g0yT
         jZMdS4zEO1y0D3gkHsNW83fjf9Rl8gRUBG9vCTeGaYI5Ig6nGeWOos0rVX5T3RaEnwZg
         8Jcs/h9CfNp/kaIRoPH7yfj4pFOE+4aVMQcrbbLe0JaYydaEwaLNtVLxAHE3CTLCU7/L
         dV+XX9iYOEwXsoorT4r/Ri8BrwBn4Szpl6GIHiQSm3/HDRbOt+sVlKbmTjQvFWboOomA
         qPx8x+SWbnb2LGzlYnB4J4GLAMCtVNArD1E5iFR5jCQ8x1DfDmZgj42qcoz9j5aKSfOz
         umdg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797924271; x=1798529071; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=L9vv0qJPrE6WEH+cfSfRVrBcbLCssdSB7aFPy4qpofs=;
        b=MfvfeS2WMQO8e5/VEvOXIf4ozPjZvukJk201ctP/wbyhkdR4e1Bwi93F7Etyz/VLCD
         U0dpmMLLo3IFkuvFa+9LapIizsV2vQJnl6n/e38C8wou0hX8JLAek54dmp43FQ8Sd21M
         Qq0/Wc8twRUWZzGcXXF0YVQoiUGSqdOpj5D+itzx8Emkg+gMxOIoGA6U2ijIelOhVPMS
         gSqhNE1I/Vi4R/Y2hcebLb6437vW0uRqeY78LIJr/g3m2/ZBPKWERs2W27hK+rFEzbjs
         0neZO0YW8aIUA7iKv9tAbZMSIcNt6MD+JOT36uyX5QSJ1YKdHNhK23F8EQ0P13+sDFwy
         RG8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797924271; x=1798529071;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L9vv0qJPrE6WEH+cfSfRVrBcbLCssdSB7aFPy4qpofs=;
        b=WaeRojS8vQlnOmulzoMz8XKssOIwq1/BCjks/z0MALl3/WiZcaMWtXYRpYYlVzeMuK
         JFDxwFs44uCQlgeImNr6jS7jk/3yOax6yWbLRut9EpdHFo6Oyp/8LezqRa/7TCuem1eU
         VCIG3+G0hYJblEcuKvaU3uTftRkxfTlboZ+VwkP7miBMSSqgUacev4LQGkU7SHeqb0lZ
         vyBe5yk2zzafun52JUkiF9zi5Lk/Yb+yWMugHxjW0SR/HPfMS3UKQR7dtlVd+g5DUOj6
         oCOl+zhU1M6kQa+bAXjbqYI54nu/D7ce/oTsRgdbej8rMJk1L6S1bkBgvMjO8peYjQqo
         +SjA==
X-Forwarded-Encrypted: i=1; AL+hErE32wVJeutZzNYAQNa0sYlxfRzF22VZh26mdGETKP9QtTmbfjSiMeIBrEgGvfi5ml+x4J4OgOp4b9E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVNdfpikOC1kuYsCHJx3BtXqZx5YXb/GT077cdQClbCyNfGcr+
	pv3DtAchAMmEMVSleA65fBWCIML3BQdmAGieuylepGtWQsEtOdx8AEGZ3dTG0bmuX+bKV3o8p97
	0J3diM6AEFD92G0xVDRh8Z5puYOnHnsjVaoNrR9c=
X-Gm-Gg: AZFdTZd+TeQW9olr5RXtoEIc8sA7QfXDLvb0mipB0/6G98AfVfpApI0LBh/KlQb68GV
	cjITgJngjmwI/veeSrMw4LlHjq8F5c/95qjs51kbPfJVa37dbI4kfNC+i8vtoO8AXKhWwjdCuML
	fv8lWJtQrrEk93/plUy00L03dTr8n0+ehwb1jtq7vaHPGDUufNn8xD2myIGevHAwCDqObOxqtJR
	d7ZBqE6z7sKv1y4nb/I9Gzx1R/TWBDFXztQQduuw9ftHNSgrGbWNZaoUqT8uhiX21y3Vvd+XaDl
	X/bO3T5iNCZ/hCFj/8Oe2LFqFneis8UwnnnfwjyJqGiVZaKLD+CxohCArQhVSHD0DGhUysqFu4V
	bprAtFUiq8/8ond1Vfa/AnaPz7/Ju+9qrEERWiqCuJDwpz8n0y4Iv+cRzszO28+T0Yzxi6XBJVc
	Jc1p9AUz9lOEql+Nlk/vnJ6VHGM1jilXxFR5xcxwVjBrBfWJoQ
X-Received: by 2002:a17:907:940f:b0:c56:5d4e:1ef1 with SMTP id
 a640c23a62f3a-c59ea82c1cfmr67998466b.31.1797924270922; Mon, 21 Dec 2026
 23:24:30 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218082336.GA167635@black.igk.intel.com> <CAKj1K6FVVjDhfLTjR==R1O-EEt6FKjDjYS_gdYcrXko__jWQeg@mail.gmail.com>
 <20261218132643.GB167635@black.igk.intel.com> <CAKj1K6EiFkP6pu_=Fpzvd1fLNhZsu2uJMuP5xdcLyNnrtcPdug@mail.gmail.com>
 <20261221091547.GC167635@black.igk.intel.com> <CAKj1K6FV=EPGMfzpTozmQ1WXDkinLVtpfHE=MH3H8CH-K8hPrw@mail.gmail.com>
 <20261221132843.GD167635@black.igk.intel.com> <CAKj1K6HqWQEDTWqQE8YxcfOSVymoUtpvN36bQzu4ra1ViK4tsA@mail.gmail.com>
 <20261221152439.GE167635@black.igk.intel.com> <CAKj1K6FHA0PhqhxLitBRUkSe-0RKX20kU9hN_=jkaYTmpjdyOw@mail.gmail.com>
 <20261222063210.GF167635@black.igk.intel.com>
In-Reply-To: <20261222063210.GF167635@black.igk.intel.com>
From: =?UTF-8?B?5YWo6ZaL44K544Ot44OD44OI44Or?= <zenkaithrottle@gmail.com>
Date: Tue, 22 Dec 2026 16:24:19 +0900
X-Gm-Features: Aa3M54oqQdfp7Rxqi_4Zle8oQVCOlJkrQ2ZpGuiv9Jr69fjH4sMROJKhWsWIji8
Message-ID: <CAKj1K6EPk_SCDb-EZ40bhiZagAu51DNwSgyj6c5tiZrw0aASPw@mail.gmail.com>
Subject: Re: [WARNING: UNSCANNABLE EXTRACTION FAILED]Re: thunderbolt:
 host-to-host link does not come back after replug on JHL9580; delaying the
 retimer scan avoids it
To: Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: Mika Westerberg <westeri@kernel.org>, andreas.noever@gmail.com, YehezkelShB@gmail.com, 
	linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Mika,

> So at this point I don't see any reasonable software way of handling this=
.
> My suspect still is the PD and for that I can't help. I suggest working
> with the vendor to get that one sorted out.

Understood. We have already asked the vendor about the PD firmware and will
now pass on your conclusion. If they give us a new BIOS or PD firmware, we
will test it the same way and report the result here.

One thing I should have mentioned earlier: the vendor told us that they do
not see the problem when both machines run Windows 11. We have not verified
this ourselves, and we do not know whether the early unplug is absent there
or happens and recovers. We will ask them.

If the hardware folks need anything measured on these boxes for the stuck
sideband, we are happy to run it.

Thank you very much for all your time and help on this.

Thanks,

2026=E5=B9=B412=E6=9C=8822=E6=97=A5(=E7=81=AB) 15:32 Mika Westerberg <mika.=
westerberg@linux.intel.com>:
>
> Hi,
>
> On Tue, Dec 22, 2026 at 08:21:05AM +0900, =E5=85=A8=E9=96=8B=E3=82=B9=E3=
=83=AD=E3=83=83=E3=83=88=E3=83=AB wrote:
> > Hi Mika,
> >
> > > Did you unplug it?
> >
> > No, nobody touched it.
> >
> > > If you did not unplug it then can you try this again (no PCIe tunnel)=
 and
> > > see if it reproduces?
> >
> > It reproduces. Same setup (v7.4, nothing connected at boot, not authori=
zed,
> > hands off): the unplug event came 10.027 s after the plug, and in
> > yesterday's log it is also 10.027 s. The trace shows no control traffic=
 for
> > the 9.4 s before it, and about 2 s later the enclosure comes back as US=
B 2.0.
> >
> > I think this is the enclosure and not the JHL9580: in November (kernel =
7.0)
> > the same enclosure also dropped after 10 s on the AMD USB4 ports of the=
se
> > boxes and on another AMD machine. With the PCIe tunnel it stayed connec=
ted.
> > We do not have a second USB4 device to compare.
>
> I agree this is the enclosure issue. It may have some sort of timer that
> resets the link after 10s if there is no PCIe tunnel. This is obviously
> against the spec but not related to your issue.
>
> > > There is also difference since your hosts are both v2 and the device =
is v1
> > > so when you connect two hosts the link should be Gen4.
> >
> > Good point, so we connected the two hosts with the enclosure's 40 Gb/s =
cable
> > to get a Gen 3 link (7.3.0-1004 with the 1000 ms delay patch, one run e=
ach):
> >
> > - Plugged after boot: unplug event 69-71 ms after the plug, link=3Dnone=
.
> >   LANE_ADP_CS_1 =3D 0x5c14001e on both sides, so it was Gen 3.
> > - Rebooted with the cable in: link up, 20 Gb/s x 2.
> > - Then a replug: unplug event 85-88 ms after the plug, link=3Dnone.
> >
> > So between two hosts the early unplug happens with Gen 3 too. One diffe=
rence:
> > with the 80 Gb/s cables a new plug event follows about 160 ms after the
> > unplug, and with the delay the link then comes up. On the Gen 3 link no=
 new
> > plug event came, even though the retimer scan had not started yet, so t=
he
> > delay does not help there.
>
> Right thanks for testing.
>
> > Logs and trace:
> > https://github.com/zenkai-throttle/ms-s1-max-usb4-hotplug/tree/main/log=
s/usb4-device-20261222
> > https://github.com/zenkai-throttle/ms-s1-max-usb4-hotplug/tree/main/log=
s/gen3-hosts-20261222
> >
> > Is there anything else you would like us to capture for the host-to-hos=
t
> > case?
>
> So at this point I don't see any reasonable software way of handling this=
.
> My suspect still is the PD and for that I can't help. I suggest working
> with the vendor to get that one sorted out.
