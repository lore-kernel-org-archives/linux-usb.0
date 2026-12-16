Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440355;
	b=Zjv6FD5Ijz3IbBspNH7o5nT7uOzm11jnbQnfVCu9yWfqjzNmDIDQPPGZ1UZbLTdi27XO
	 mgswkuED1BJqvXQhqu1R21cq8vpTNkiI8hYVSoSaJlRjHNXDnJaOPEGrlDI8ArrKL2hU2
	 eSZi010f1p7NJd2Ey/xhm7Z1SZUz24qMBzZFs96OjBJ+gkSpUFwTn1KyfBdElIxzZGUa+
	 zBeltDWIC+ehfQEALvYNx+pZKo61T6GnGrO2ATNzogHG6YuhWzU14Fvttc3OwPpLMgYsC
	 G89WZd5ls/6TFg41bJ+X4gC+7pNREG8LSv70dmPdeWYIVY5iI2AplYhPYqT2qXgqxcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6D7EYjbcJTkoR0DuUYL2aS8DjiLP+xds6/P69eyJCt8=;
	b=256ThetkBI+0nTgEPU4/egm6AkMpktbywwNc1kdGxKWJROZzJN8sXC6ovkAEZdq1XKs+
	 RVetYjqvGdO22fe4c8ZaADHp3LZkxM12gLaksgpEazlOzu6OQQlFKkUPJR6PvUz7X/e19
	 AIxvnSem+0osSOQWsRamx15RZnsY+TQAaZGjppIsnepmopuiRGVdcqskpSbCRJ2FwSGgZ
	 2sW/UVohGEmyigwDj7si03dLHFSxLr7kLUNMxwndQt6YKCR0eMH84g5ATI3tb2cy7J1pI
	 tvpiyOkUNEv5QsRwHaQEpxCaJi2OdeGmohDhLvoCiAvsETQRwosbKhD6SSey77WTpCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="K//JzjVS";
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AA3A606A31D
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 16:59:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AA3A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=K//JzjVS
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ccca948203aso1095449a12.3
        for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 08:59:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797440354; x=1798045154; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6D7EYjbcJTkoR0DuUYL2aS8DjiLP+xds6/P69eyJCt8=;
        b=K//JzjVS2+G2t1eqTumkm5lFIq2W92jydSHBGlzPSETuknKkYDrlm7cej+tuVX3PZm
         mGLgtCfSUGZ6B6m97hOn/D4gPkrt0qpWe+QmtkSomwtOvMmqj5aywzoKk5OL53qIVIoa
         sjBlyQisMmsinvSoA9n4AXHg6IdozGtvRTAQo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797440354; x=1798045154;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6D7EYjbcJTkoR0DuUYL2aS8DjiLP+xds6/P69eyJCt8=;
        b=2ieiN0/agvRzUf1picnhyEFTbxrQUjoavvHvAudU4kGb/LWmvSeYQDR8YNIKlKFbJM
         vpW19MgX7fBaE9BHyJhaam0fOuv+Ooml9mBY5XvnqH0K2czB8s/krKdGdlAehFP2l82/
         1iCup/MSfvaF9OhZQRLTbQZmu45pNHHQD8OmaMJ/k6txVAFURQngAognZruBu6ZfD7S+
         4SgfVjsut/U+BaVuwbxrFpSFNcJ8iuGqlfsT3N7CQNiBQditfVJI76P11Xgjld6XkoOU
         rCsnv3XB9avhUwW/FaC6F65sw+pREAjjwe5h2kIrzx3hUW7KaBsPZDGWMhpwfe+V27je
         Rv0Q==
X-Forwarded-Encrypted: i=1; AL+hErHV6W15qCXCJ35UXGv9/2m0xm2Nx1v1UFHUWCaJ1YhzU4YH2jkcCmjDmFJDzUQSmITycoFxKeqBMv4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGafNOtHp7yo3CaighgETYGm9Sze6GOqbrn2SM+VV/nLRRvyfCp
	MedBDcv+XGPBOgQtBxkEfVL0EfVid53aXgASQFggp/E2gDFjZ+KPQ3vTa6PbC15NGva7v1PjiAw
	6CwM=
X-Gm-Gg: AZFdTZejG95rZSaQCbGNeAo11Bwvnv5JJbjM8icVFWDMD+fpA82KANor2OfjesZ3WFe
	BJmMaHoqQXF+jBcm8OW/4O+3TY5kKnPIVVPT4TVYFAITDYb8QY/V1qzPBc2SS7VWP4YQBGehWDD
	zJHDRYQCJmhey4tAh+lV9sac65Sdo4xQvRNO8OD8Oot9Lwpjc5Tql8LGANYipr/io8clPuwKyTv
	HpRdVt42fNxdAAkBojg3m5aRVyIfzMCT46PkzDgKvH8OGtXvmON/mAiVqe5l5Qy/rOTHeTw93YO
	eBfNqqwSYO6xm75PejTONR7DLfLtJ6jm7fihrt2MdS+4L2q24uAdvFsf10UBMP4OTKMnh3esheN
	+9J7NFZ+tP+U1UV1ikhARU8Mk1PrGKxd/lCauPQjfE2/Lq+Zb+OYl0fs9q2M3S2Vn4hlbq3yG23
	BglGQdvy48Wp80RfwZ/CnZNwPdOYy0HNWw2jMfst92Kobr9o+6XHbrJlVBui17/91Q+tmzO/YNa
	JdbbDRZxkr6UBUw08MzGlnj9Ch81oN0JWHwYfYk0zd34B/VNGUvEt8UAPzADrWuk0rp8vUsOKs/
	oLcxyKZ5fOWB4cNLS4uLpt+/gMogQTfFU8/NksGsKxyV9pZPH6SECD9GPE4fJn6poy0Cumw+wx5
	T2biLUMJw28a9+janphc4wmUHAvIN5Zob
X-Received: by 2002:a05:6a20:94cb:b0:3fb:a69:848c with SMTP id adf61e73a8af0-428312d375dmr3381427637.63.1797440354396;
        Wed, 16 Dec 2026 08:59:14 -0800 (PST)
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com. [74.125.82.47])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef72f71456sm5774968b3a.0.2026.12.16.08.59.13
        for <linux-usb@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 08:59:13 -0800 (PST)
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1a2761c69fbso4047433c88.0
        for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 08:59:13 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErELFteJQvovLSW0GWiWEQgVOCOVjpGtBEBV0Jms7uFX6eAS5n8L+995BIxM5ex5SsdCfIiEQAOyQzQ=@vger.kernel.org
X-Received: by 2002:a05:7022:b162:20b0:1b7:721e:ebeb with SMTP id
 a92af1059eb24-1b85744e649mr3428142c88.10.1797440351982; Wed, 16 Dec 2026
 08:59:11 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261021214808.58609-1-rrangel@chromium.org> <f849dfc1-c7ab-4285-b668-b37eb15e37b4@linuxfoundation.org>
In-Reply-To: <f849dfc1-c7ab-4285-b668-b37eb15e37b4@linuxfoundation.org>
From: Raul Rangel <rrangel@chromium.org>
Date: Wed, 16 Dec 2026 09:59:00 -0700
X-Gmail-Original-Message-ID: <CAHQZ30CGhApCGEncSBwhCWWdzpPxpy8J+-RtK1-OKWHU2b=iYA@mail.gmail.com>
X-Gm-Features: Aa3M54o-ZiOMZmYVRRCU1duDwSO57bKLgBX14x47ppj-Z6PDyuJOjtkQAfG_5Yo
Message-ID: <CAHQZ30CGhApCGEncSBwhCWWdzpPxpy8J+-RtK1-OKWHU2b=iYA@mail.gmail.com>
Subject: Re: [PATCH] usbip: tools: add --sockfd option to usbip attach
To: Shuah Khan <skhan@linuxfoundation.org>
Cc: Valentina Manea <valentina.manea.m@gmail.com>, Shuah Khan <shuah@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-kernel@vger.kernel.org, 
	linux-usb@vger.kernel.org, Hongren Zheng <i@zenithal.me>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 12, 2026 at 3:45=E2=80=AFPM Shuah Khan <skhan@linuxfoundation.o=
rg> wrote:
>
> On 10/21/26 15:48, Raul E Rangel wrote:
> > 'usbip attach' always opens its own TCP connection to --remote. A clien=
t
> > that reaches the USB/IP server some other way, for example over a UNIX
> > domain socket or a channel forwarded by a multiplexed SSH connection,
> > therefore has to expose a listening TCP port on the local host just so
> > usbip can connect back to it. Any local user can connect to that port
> > while it is open.
> >
> > Add a '--sockfd <fd>' option (short option '-s') that attaches the
> > device over an inherited, already-connected stream socket instead.
> > '--sockfd' and '--remote' are mutually exclusive. Because sudo closes
> > file descriptors >=3D 3 by default but preserves stdin, the typical
> > invocation passes the socket as stdin:
> >
> >    sudo usbip attach --sockfd 0 --busid <busid>
> >
> > The descriptor must be a connected SOCK_STREAM socket: fstat() must
> > report S_ISSOCK, getsockopt(SO_TYPE) must return SOCK_STREAM and
> > getpeername() must succeed. Both AF_UNIX and AF_INET/AF_INET6 sockets
> > are accepted, since vhci_hcd only requires a SOCK_STREAM socket. For
> > AF_INET/AF_INET6 sockets, TCP_NODELAY and SO_KEEPALIVE are set as
> > usbip_net_tcp_connect() does.
> >
> > The connection recorded in /var/run/vhci_hcd/port<N> for 'usbip port'
> > uses the numeric peer address and port for AF_INET/AF_INET6 sockets.
> > UNIX sockets have no port, so 'unix' and '-' are recorded instead; this
> > keeps read_record() working and 'usbip port' shows
> > 'usbip://unix:-/<busid>'.
> >
> > Update doc/usbip.8 and the usage text accordingly.
>
> Does this patch fix a problem or does this add an enhancement?

It's a new feature.

> What doesn't work without this patch?

It makes working with ephemeral SSH ControlMaster tunnels more ergonomic.

>
> thanks,
> -- Shuah

Thanks,
Raul
