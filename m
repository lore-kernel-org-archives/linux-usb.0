Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797349443;
	b=QOUu0vaw0Yhv9VqE9J/VAmbIv+iUCnIP5CdqMFz+JA7t5YfNfgQTQSMvyH30J6r00IXS
	 FM44g/ulyIMP8h+deC3Xf6Q3X3NjGDDfoqUA0vpsuoi68zwm+mflKrDvF1pSpONz0EFQA
	 CZwlYoacbGhCeUy1gZ1ycIqqtYgEHflDgTGIArTMoi1oK7YhG5DsmQBpi7bkBo+dwgT2F
	 S2fbtgA/XfwlJaAVqgx6lM3AwVOSFL5foHTOpgZ9czg2rWrwbqCJD1+V0jMugvFoP9l5s
	 /3sLmWFWZg5CwysyQGfFWxNG/bG8OYj/WeSfpeUcPASlbqjd3rVBb3Y+NZw6sl9HKAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0CFhatgy4RurDIAWipFwu1f1qew5y43Bl1URNptj9pc=;
	b=ya5OXozAHzaMT5zV/SOgbTW8//oAy+nk6UMjDjyvjuJuYJnzYma0oAfqLnJgij+tsapf
	 6mdXqrMSpd5ve3eudv5rmWNHZI8qtDHsDMG1ySi27gjvSgnf87HnE1Naz8CRNW7B/8TDu
	 QVKWVgySP2R/9nEUdxxr0/Hv5ECIaZySkLPLKc6F1MRzepZgsQ7D8zmBJdryl+pS02XEf
	 Zbu1jw/DgcdhjIYDK8tcGXTOSGb2QrWp7k65cGeN2ckfCUt3aIZ3iuiuvypBeS/m5Vj7Z
	 AusMep2tSKSGE7/X19MiQuXHKmY9dF7HId3bGm9FMyDRnvlpsfPGombjnRPtflDdIGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="K/EYezF1";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97A8F606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 15:44:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97A8F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K/EYezF1
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so146223966b.1
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 07:44:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797349441; cv=none;
        d=google.com; s=arc-20260327;
        b=jVbqOGLHlpuoVassgVUCeMj4HTedhVoMcw9SFrO6nu3lzA93NkBfZ4Z0AMgmgVdzt5
         sCQnxligByDVzBANduwZlvIv7QmjPnOeAUIs96TRlAg7JJP/E3Ef+XBcTJCTiwQcSYgv
         FvYZWqOXb8PS/T6h+hrb7CqgM6SqqrnzOup/LhKeNkrQBh4xu+GfkzxsHNcWwL4UjmBe
         hSiVSFRbQIQ09HhrsZG7O+qAd7X9RzGdpKBPILw3ugIAsdH92fIWvMtTyu193bUpCGZo
         mJiLZxDPaDzga61RYb5lNikEdAZ7Dn1suq3nqDmHyqQe9voanzui3zycGQYcms7gcapP
         cKow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0CFhatgy4RurDIAWipFwu1f1qew5y43Bl1URNptj9pc=;
        fh=2YvHPMYN8pU99P2v0BkRQhoaAon8hrgiEvlDiBYMNog=;
        b=E0B9fEPu9cLriTlHNhZSl0pz9V4R53pPy68a+LK+6HDVoFSDfQUbnI/rLTmCwrm4P4
         ezqO0vKqgBvSqbBmi5SpGwicSRPtgpjC15Iv6r0PSFajG+zYNfmW7uqMcOPgsJWwmZHY
         97xTxGmIHgMU/94HOmUsaU3eVi/lpULr+s0KaMyo45MfDNVC/TZip6XC5kjAn/Jx2F3+
         fyo/7oZTNQ7hMJGuUy+r+IfeDtU1T6iGK3P2/u2FZrvlmPjaI7i+jsM9Gj+BbQqvKgeh
         tTIkqedsonROzOd7znFaBJS7J4R04ECDpvtSgoSu2LqKCJQ5UQ6TSSkpeZNSpAfV25Eg
         dyAQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797349441; x=1797954241; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0CFhatgy4RurDIAWipFwu1f1qew5y43Bl1URNptj9pc=;
        b=K/EYezF1XBeqa0oNVFVXrKc9/J4YWfDHROtGtPz5rt5Hr0H3kwBzcg23w+cvt7lKb+
         bGcsyBgM5SwqP3gBzZ0KmxDnnHt+6zM9PPoDYDi9roWUwxoGF8nlsA2oPz3Q3Ub3FJRC
         Be6glz+WSNO2r5QRGQRO2mgH5m4I7zZaLu4USmZyiJhI9DKbA2hVRE1VrgRnpy4kFXio
         8SNRdZ57XWq2sOYUMqQU+SjQIGPRVHwPtgots7Gu4d+EovlAst+viL3+TjoIjb9EJZ+Y
         9YTgnaIl1dfEnRdThuhMO8lSXMuiIKCpM+GiFvSx3EdA8s5GKzDZ3VyjvlfVgfjsfMjV
         umIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349441; x=1797954241;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0CFhatgy4RurDIAWipFwu1f1qew5y43Bl1URNptj9pc=;
        b=SbtNNcyawkYEm6BGYkfMKFtlHDlUSNop/Kej101SkOfwoTI0joAUlZKeLuP3pRSxK+
         WHG/uCoBMvDCaZutrzaGzCYmWlT+GLnvGQsSMqaqYWDWhiPUsFr6kIud+VMzoT21gM4J
         sthpERhl0Gddw3oH4bxZux0oE0FaRZah1DA8kuH7trKw4WJTRmNAatsQ6X7hb6Yu/71Y
         yKcWyaNOboMCDowzyPpPJpTvEUt0jK7NRXXV2xJEvr1cqBkfMbcZKMoIzUYK2Ghag3mu
         6mYvCMBlSKKI2u0YA+CR5Unb9uHzKmUiqiZkrk5N2iliwSSj7pMtjdQ4n++77JVElACw
         sp/Q==
X-Forwarded-Encrypted: i=1; AL+hErGXjI4KTuxjvjyTOAtDqpwBq5zDa7ghl6hzUCQ9g5LyMo2id0AUZnhTAQcqRmgUihQKANElcUg/Jac=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfZsYA1yUCyJwWrvorTm4UMXu+KhIWECI+NNliGtqWwL3z/nW6
	BY3DUsXYpEtX2bYRMqD65baOoOuziCQ6fCZtdBDo6CaVADu+zWooSnwth8kN+MS+3G8zJ4BWild
	ePyTl+5A3RxQo2jH+YeeA2G/VzM8IFY595SyX
X-Gm-Gg: AZFdTZfWIVstbls2aYEylIWaez6oTeuPTrDKIoGv3q//hFYL6MldObVgbCZhM/HPz6l
	PC5tFbWgknPSY117dU57TcCqv++3CMrXpLQabJ7MfWe2EYfpOAsepiv6RlH2g/ulGBibEgIYlEj
	vtLMHPNGqUn0PetTTs8/39zFDT99svF/XX+MSeKl0zvdGzq/s26Rm4nuwKQei0IdGSIuh8tvwt4
	LrZfqUU68fyKbwoDQ1TUZPpF5DkLD0Va5mw2kkfX1kVJEYJnFDLWMwK0Kj4ilAVXCraAPeIrfGn
	Z2yzk17+3l/ChvbyCi5VP0x/eGF2dCnLkyQzrNYIXxErplA6OlocCcjQRJ03sT2V83ejjYTNGDs
	2yXHLJKtzmERxP0hl7AKQH9wJ5prD1jNbwNq0anKPb7dCoLxmD75hDVn3yWFWtqoCLb+R5lhyK5
	rl1j11HOHsJhUEvw==
X-Received: by 2002:a17:907:3e0f:b0:c55:9daa:8e5f with SMTP id
 a640c23a62f3a-c564b304361mr207930366b.49.1797349440537; Tue, 15 Dec 2026
 07:44:00 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212-ps883x_vddio_delay-v1-1-95b2f8c7814f@oldschoolsolutions.biz>
 <9ecf845d-d05c-4f24-b7cc-375e8fe240d9@oss.qualcomm.com>
In-Reply-To: <9ecf845d-d05c-4f24-b7cc-375e8fe240d9@oss.qualcomm.com>
From: =?UTF-8?B?UmFtw7NuIEplc8O6cyBNaXJhbmRhIEhlcm7DoW5kZXo=?= <ramonjesusmiranda@gmail.com>
Date: Tue, 15 Dec 2026 16:43:47 +0100
X-Gm-Features: Aa3M54rxXm-gjSPNl9uMRecW24m7sZa_fE8LgQHs-hQFqVzSYRrJYdhVDIsf5WQ
Message-ID: <CAP08=V0RHmw868GCUo1hnASXwGbrMA8q8dK9CkPdDqrBwTM0CA@mail.gmail.com>
Subject: Re: [PATCH] usb: typec: mux: ps883x: add VDDIO stabilizing delay on power-up
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: jens.glathe@oldschoolsolutions.biz, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org, 
	Josh Pozzolo <sweatshopking@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Yes. Both arrive before the retimer is configured, and they are
correct. With kprobes on a reversed plug (port 1): ps883x_sw_set() got
orientation REVERSE and ps883x_retimer_set() got the USB state; the
QMP combo PHY got the same, all returning 0. The first
ps883x_configure() after power-up then writes 0x23 to conn_status_0,
the expected value for USB 3 reversed. The SSD still does not show up.

For comparison, a normal-orientation hotplug from the log:
  18:34:59.157 orientation 0 -> 1 (retimer powered off)
  18:34:59.158 configure 0x21 from power-off
and that one enumerates.

So the events look fine; the retimer just does not bring up SuperSpeed
in the reversed case when it gets its final configuration straight out
of reset.

Ramon


El mar, 15 dic 2026 a las 14:26, Konrad Dybcio
(<konrad.dybcio@oss.qualcomm.com>) escribi=C3=B3:
>
> On 12/12/26 9:28 PM, Jens Glathe via B4 Relay wrote:
> > From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
> >
> > Since commit b38fa168a848 ("usb: typec: mux: ps883x: Power the retimer
> > off when not in use"), ps883x_configure() powers the retimer back up
> > when a Type-C event arrives while it is in reset. Unlike probe, that
> > path releases reset immediately after enabling the VDD IO supply,
> > without the stabilizing pre-delay that probe waits before deasserting
> > reset.
> >
> > Factor the reset-release sequence out into ps883x_release_reset() and
> > use it in both ps883x_retimer_probe() and ps883x_configure(), using
> > msleep(20) rather than usleep_range(4000, 14000) since a tight wakeup
> > is not needed here. The delay is only taken when bringing the retimer
> > out of reset after inactivity.
> >
> > Thanks to Josh Pozzolo (sweatshopking) for investigating the PS8830
> > power-up timing on the Surface Pro 11 and suggesting adding the VDD IO
> > stabilizing delay on the runtime power-up path.
> >
> > Link: https://github.com/dwhinham/archiso-aarch64-sp11/issues/42
> > Fixes: b38fa168a848 ("usb: typec: mux: ps883x: Power the retimer off wh=
en not in use")
> > Suggested-by: Josh Pozzolo <sweatshopking@gmail.com>
> > Signed-off-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
> > ---
>
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>
> Konrad



--=20
Ram=C3=B3n Jes=C3=BAs Miranda Hern=C3=A1ndez
Nefrolog=C3=ADa
