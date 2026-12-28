Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.130
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798441954;
	b=O/N083niVPjc9cNWNDojjAHq1KBX+T+32jzRK2mMF+saeW0woLH/LuABwhKDG7H+2/6Y
	 yJKy9Ar3BTf5P4fFSKTisQ0KZYt/9TT4n60t2KNXM9sFO1VK3XukrwYJ47KGE+n5Y5PHO
	 lJSDvBNULB05jN0DGN6HNISDlrlaNN7oE8X5DQSHc+p5uL47YVaE22vmsw/cXaPl5PUx4
	 MJYDEZGIYhhf1S95Wq3VEeB92TqaaA+nOBHcgsi5TZtJOFu16qfmCnTbUWCBSdIy5ify2
	 KRGD5pQAuZowbkHFMlEfCQBV6gh4fBTzvbQDGVWHcfltuvQ9V0gh78r5u504hdRn38w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5PfSpXEDgKKqipNA6P5HPT0LnDvc2xgDAPOTej713Qs=;
	b=mIjCVUQd2l/Yc6hNp0KyLciuUpu0FOyEZsstI+eyuWsyQY6kfE3YqFY26XuiVzrES3Y+
	 wPUWU+0qDnXcj2D/AV/donTUuSu35ARJeZRaFRTVSBATWu0XQ2CMzTcX0qjfoujv3zSIR
	 1AoK4Z9c25nPokEe9kHpfxlQzY4d2rQhwF/vHbttis78wYIUJCoXk18jgf4BGrQGHgDOm
	 zM+Z3WbYpRRarq5FOeHCE5DlqIuU/QS4SsKqSOlJiHbyhjxomeezQf93c5FbYn6k0HzoN
	 kGnRO382e9vF65qdybrJk9YKnYul3vG6ye6oJvTnSEe/Fd1Dm1CcnhgnUN/rcqSXpfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vYNOVLPM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.130
Received: from mail-ej2-f2.google.com (mail-ej2-f2.google.com [74.125.228.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41667606A682
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 07:12:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41667606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vYNOVLPM
Received: by mail-ej2-f2.google.com with SMTP id a640c23a62f3a-c56ff147f02so245948366b.1
        for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 23:12:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798441952; cv=none;
        d=google.com; s=arc-20260327;
        b=A/IvKKVBQDqbLL6x6VLsuCkM+gq8+EfiuWkElwbFhiZ+fuQ3eUsl/HheWRUG1N2koH
         X+MQzrwlRjckQbPOYTlGTByLzAJbmYDPykgSIbpWiwncaTuVyW12/GqUT37vIrur0gSj
         jSJQN1kp9huuckQR/siCowMuqLOTPOgrkUox3W+usITDcJUIOvyA1ScQCyf3ZXz36f+g
         mkaEDQ1IwIbf3zuWYPFHiw2z/FKAOq09+nSAjnraJp/alldT2LyEmBiD9OAZEqygP2jl
         kIyh35OI71xKSmi6ROr2rTvFL8NDrxfN8ucRvhyBZCnI+qxZpHbOatVF9ivop339BKtO
         Wckg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5PfSpXEDgKKqipNA6P5HPT0LnDvc2xgDAPOTej713Qs=;
        fh=pLnB6EcNeY75JwMR7MxxJOZHlJ1oOmhcNW8Pm8gb8yE=;
        b=qfNoci3I2eYpZkmyRy7Qeq13ZVqOPypHCVS60/zyn2kfSLhtaZVVUVG72hyqlaqn/O
         uGhcKn3ozBQ2IKbOg6Yl7bc7Uw9ugURsBHp+D9bIqQG2vSBLZwusejej54cJ+b//JcHK
         BXjr6pjAjxGv2eCcck/3TkRxSTMFRTUQyYVMupoyhxifoG56486e7Zi801TvHnEq/5Tx
         ahMYcjJEXM/wDesk1OLUPjp+mk0JHmaEQHW3qH2C2cDTWm/lraSnp1PeiN0/jj3g9eB0
         3wdlWwHmBH6jzWSjx211akeF5MXR/rcnUAdTEYDnr9172oWclp1HYLTr19cWQ4eGD721
         tJbQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798441952; x=1799046752; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5PfSpXEDgKKqipNA6P5HPT0LnDvc2xgDAPOTej713Qs=;
        b=vYNOVLPM5jW6tH6bOwYvCdohac7JNw9PRE9JyYwnooS4K0hnczRz2tyvVk7wyySjyZ
         021BHaP2QjEyRW1bI/g/iz1Irwtpy7rxQxQh7947vwgh5NrrE4d9tgekiSaSDdJ8QNSO
         AeHnT7Ok2b+XRTwBqLT8M7eZ1MWBOYfbe1MdD/8lVFNYlj4+bkvUJSWwnWQ5G9VmDkEF
         vI4gI9F++iZ92yDHyGDjhTHd1eFyM28xn/6G5O1sjVCL+LSzqOKNqJtrrqq13eo93DEk
         Z8dbfxlxTDWreYeHutZon8E2VFFXJK72Qm4URIZDrKwT1HnzkbmhWUB2Ty6WaVsqxbi0
         X33g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798441952; x=1799046752;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5PfSpXEDgKKqipNA6P5HPT0LnDvc2xgDAPOTej713Qs=;
        b=iy9qSLjYVA9CN0qA7wzz1UF9n3QmLl4aRWoW782fkQWxZYSPWXTK8QjLiQTD0fI8JX
         0ormguK1KgzvYtbIVbXTjS3nU+p8sWBH4BNmMRKDWPk7HmtfcrM2+FXS4TpULAjQZgKg
         6q3Sq9AUU7MW9kxUl0m3SvRrsS0KtwHhFlVuGd4ODASXtC2m2LtBu/B03+otMC9jc6hZ
         X0MmfCxe35Pc7CKOctRNK0saoRwDZcR9nOM9HnmsZSRhEzy0CUYQwdMFG4cQxXvgjYbb
         WmfJi5Y9jwFhGuwTWnHpGicy6q0wstZjPGHDo/M4HI+Wy7sYNFwO7IjTr2uh8kBQUbTz
         7szA==
X-Forwarded-Encrypted: i=1; AL+hErFHxj6DNz0LQ1T2E9nsL4N9kLNJZ01mHvu+JN/PMXzxvUoORklIqmwz3MN4k18bcwIDXGgzIr/2s2Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFosbKMDFsFFYbVjRqzzSzsoUxJjI0YHb9bGTCMchvpFqqM0aG
	XXWP/US7hq0AgKHwdUqS5QOP9wR4bZJt8lXCGsJM6fwfd2e0YGqDtpcOdheY5NLfipqppsKKf88
	bEnuOkXmyGNF2V7XUIoHZ5yMr/5qyZA==
X-Gm-Gg: AZFdTZePwmwg76sTyJs9hytf6IjXyRIy0Ak2e28HOderrN1+ytaaupADWK916pCnx2p
	GtkuFZAgMOWWVUCxHQwS84HDCVeNDYi8FVOSoyjzhGx6if9H856zmRZX8e8U6h2sARYalmQp0nK
	ndZfmlMzewIh58pfXkfYmPNJQN7pkj+bdlFWQh140cH0TpwBz6xuY2hrBqhj02AZ4asFi/5e9hF
	uyP34/tEYBlLwd2dPm+HvXXkMhbbHVohP8/DnUniOUBuGwxiV+DBgEdQr53fXzG448rMu/+iK1k
	gU77kZTHxb8KJW8CYMvr9PH7VsHvXkHOms1RyhCagspJxhhJJdyTkeVIA0UBX2WWK9lFE2SeWrK
	vDvALyLyF1rD93Bhy23rYTwqOK/xLlD3SfiVjVNJtqpqbFTRCsymkQ4A=
X-Received: by 2002:a17:907:9614:b0:c54:e209:58bd with SMTP id
 a640c23a62f3a-c59ea963c94mr1242139866b.48.1798441951448; Sun, 27 Dec 2026
 23:12:31 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210111741.79633-1-drunkbatya.js@gmail.com> <ax_5HRfYHgftrUyg@black.igk.intel.com>
In-Reply-To: <ax_5HRfYHgftrUyg@black.igk.intel.com>
From: Max Andreev <drunkbatya.js@gmail.com>
Date: Mon, 28 Dec 2026 10:12:20 +0300
X-Gm-Features: Aa3M54r-MogXOYzDzA_PxRRWJjZxaK8lCRbkJZGruqIx5vHd_4Qpo47x86YvWnY
Message-ID: <CAGCm0M5u1f3xcwdnf38k2G9v=kiGDVaksBHG2sPutAY702xFpQ@mail.gmail.com>
Subject: Re: [PATCH] usb: typec: tcpm: clear vbus_charge after FRS
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: Badhri Jagan Sridharan <badhri@google.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	stable@vger.kernel.org, linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi there! Just a gentle ping on this patch. Please let me know if any chang=
es
or additional testing are needed.

On Mon, Dec 14, 2026 at 5:11=E2=80=AFPM Heikki Krogerus
<heikki.krogerus@linux.intel.com> wrote:
>
> On Thu, Dec 10, 2026 at 11:17:40AM +0000, Max Andreev wrote:
> > On FRS TCPC stops sinking and starts sourcing VBUS by itself.
> > TCPM finds out about it through the TCPM_SOURCING_VBUS event
> > and sets vbus_source, but nobody sets vbus_charge back to false
> > and calls power_supply_changed().
> >
> > This is another part of the same problem as commit 863c74a0a63c
> > ("usb: typec: tcpm: fix missed frs_sourcing_vbus() call during FRS").
> > On FRS TCPC switches the power role on its own, and TCPM needs to
> > update its state to match. That commit lets the TCPC driver know about =
it,
> > while this one fixes TCPM's own sink flag.
> >
> > The port's power supply still reports being online with the old
> > voltage and current, even though the port is now sourcing power.
> > On Pixel 11 Pro XL the charging session is not closed and the
> > battery defender state is not reset, this makes charging throttle
> > after the next attach.
> >
> > Clear vbus_charge together with setting vbus_source.
>
> I'm not sure I understand everything, but let's wait for comments from
> Badhri. The change looks very straightforward.
>
> Thanks,
>
> > Fixes: 8dc4bd073663 ("usb: typec: tcpm: Add support for Sink Fast Role =
SWAP(FRS)")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Max Andreev <drunkbatya.js@gmail.com>
> >
> > ---
> > I'm also not test theese changes on mainline, but tested on Pixel 11 Pr=
o XL vendor
> > kernel 6.1 with the same vbus_source and charge handling flow as in mai=
nline.
> > ---
> >  drivers/usb/typec/tcpm/tcpm.c | 4 ++++
> >  1 file changed, 4 insertions(+)
> >
> > diff --git a/drivers/usb/typec/tcpm/tcpm.c b/drivers/usb/typec/tcpm/tcp=
m.c
> > index b95946d42162..c966138dedfa 100644
> > --- a/drivers/usb/typec/tcpm/tcpm.c
> > +++ b/drivers/usb/typec/tcpm/tcpm.c
> > @@ -7194,6 +7194,10 @@ static void tcpm_pd_event_handler(struct kthread=
_work *work)
> >                           port->state =3D=3D FR_SWAP_SNK_SRC_SOURCE_VBU=
S_APPLIED) {
> >                               tcpm_log(port, "sourcing vbus");
> >                               port->vbus_source =3D true;
> > +                             if (port->vbus_charge) {
> > +                                     port->vbus_charge =3D false;
> > +                                     power_supply_changed(port->psy);
> > +                             }
> >                               _tcpm_pd_vbus_on(port);
> >                       } else {
> >                               tcpm_log(port, "Discarding sourcing vbus!=
 Invalid state %s",
> > --
> > 2.47.3
> >
>
> --
> heikki
