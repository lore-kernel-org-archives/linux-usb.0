Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797418125;
	b=nm05O7F0uRett9enfyYdp20dye6quhDbLuGOha9aZGAEOHUYCfR+atBOpekNyuQP4wTo
	 iu1IIoXiO3jaUgU3P8rkhlwDcpqFGowrVW4HZO1LhqM0Lpt/MMO4CGNMufgqViwZqHXG7
	 QWdGPuVSAlvAjSUi8hufZdS/iOsX1dtiIRbli4HQM8edOfA2xCREKwXagNpPoLXhpkR0H
	 UwTgGdQz0OMJ4LGzYaId269Xm6EDVwLhXyiMqDk86VPyqzD05QDzvh7ZRB+3T+q4vYPoX
	 tajXnSl22Bi4tm1ogwhkGO+LD7njiKIjVz52wzuVdSTkfERdveIPs7kMuip2SCN5BeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=bi2admPLCaIja+iSlTZwils5GXgUznwHQ0VDJStty4s=;
	b=LOZFXwWtmWh2wbptkCRJ8uE7mGLRHnShZZrdqtDe3DGl60CYLWIKEpfluntLoWhqK/LN
	 gXHKMuUl9p84ZorJPLQ3Jl0pzIdtcfv9Yr//U9rdif1ya6fDHJ8z3JmckZAB00k216+Dt
	 wNhBFesVFrSZwtDUGxTbYPnjq1VEbeQMqW+izK/q/2oSDjMvS/rblTRMB513/6r6Iu37l
	 pfoIw1gXxybqCwMP/M/CL4uOUenxSApdCQMJQ8H9B03RATmNNMMBZ35hij0YgPmdwWZck
	 mCbSKIH6S1tNw3HeTLNAGWiCys1nZTO79GAYgGWW4MO5LfLVw87JiKufittXZlyYvgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hZ0XnKM7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79EB2606A322
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 10:48:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79EB2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hZ0XnKM7
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4eb1151b3easo202375f8f.3
        for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 02:48:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797418124; cv=none;
        d=google.com; s=arc-20260327;
        b=Ua6B6gv0kvpvobrxYoZOLBCc4EvyEQ+Gp/maxo5JV9FkhYw5HBeghIk8WBeOkAzyFZ
         3oW0E2Mxy9Ft/nm37mvbbydZbts3F1FR3kVywwN0Wx+EMtHJ+AQKrWQwJq9wJg6nPIK3
         zwCenqCzdRZayABuxNWD6B6ideZU8OGU9urI660GSKVUPsTKWPOVoA0yfOyH47YPNEh5
         /CoyXAq/p0gJSEszVfTlHIHlW279uJAyd/mFOzqqU+rJ+NYiWkq+zspvYGs3DwiGCtEe
         qKDAnn1IcBWCEir9522i7QHg5Sk142ahBqiJgIBv0etVav+ATIppnKkqIlttj7SOOfVg
         o0Pg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=bi2admPLCaIja+iSlTZwils5GXgUznwHQ0VDJStty4s=;
        fh=/XafWwXInU6xSAMitUKTVJtcnn7zkW/jx5Qszu7SSug=;
        b=SXFgfp0VlYXDcZP0JbgPRxmmf0BGS8hDHARMlw8OpPB80FP2HuqRhDyZid97crBvfJ
         jTzRSYOOV8t9ncPf1o7X2uj+x6G8LD/1cgM1/Ha6uhvTKzrVsxmbKI7bwfRlsx8iPYNn
         6pDg6he9qVuQZjizFCi4RikKMlorvoPxuLnnjbEnCtpymuyxUS6T5KBKaoaWzGFQx7O7
         ZwaL5broa0jDeFlI/wdGwk6of8hfxR3z/i0+OOH7SjduubYd8c+vo8qFjGtN3E7YuoBI
         a/sNiJtYlEOmtfjs4ej3zGFE9MHNy6tkb92boLjodKO+yUaiQKZLLEE7zQS2ioiAt3nB
         ErPQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797418124; x=1798022924; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bi2admPLCaIja+iSlTZwils5GXgUznwHQ0VDJStty4s=;
        b=hZ0XnKM78sD1+zDBv/urLiWq1o4HO9bAlEAAUFD6rtznb90gdmQ+qtPlMA6xi2ibH8
         G5hZae2KyGLEtsV72GN9zLfSUR+t4dsNvGM0FmzlrOtKXYHM46q8PKJDeTLBX2C/c0yG
         bS/uP8iKNR2fIc/Q6csLclInnaV+pImjGBVY1ZEi4GwCDlu3rXrucNsTNyrbRewIjfgK
         qhWI8lJ+hJW7ld6IsCmFMcwrWqxi96d2+ANTwm/5b9PGqf+WwYMgQ/T3qApUb+UsF5HM
         0c93ABaX5/xTQtvJXwgGchk5kMvWhGsHoKVYS4hw18WrXbTB+FMR+QfG6YNwdiZ/4buA
         Xy9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418124; x=1798022924;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bi2admPLCaIja+iSlTZwils5GXgUznwHQ0VDJStty4s=;
        b=NoHA6wCjPinGEyhhg1A4YjsnqaDKsxcLCdfI1I4lFol78cQwTYixsTfJTY4wYpDFUO
         4R0jgxdPF39ktpYX0Zg6l3tyU0NUegcElBW/dbPhLCmPFnzmoxjuCwm/dqHWpxvf8O3R
         LTxJalXmYgiEJooEox8LxJH0y7cPAoOebxBPW25q3uMbHJfP2Tbyrj+cDCfnTvVeRCZw
         1rCLwXQl+IWoOFZK9U+ebh7tPQ5HvgjiW2Al7UH+yE31ovUo2qYkfFEg/0lIimVzR0rY
         D2KE2xi9VehpVPSjTq0CfMWjjj7jGzfBp6eZ+lyAbc+C82K4VcfZPqWE/FLWfJV8kVgF
         gKcA==
X-Gm-Message-State: AB4q+uEXWsKHDVRsASk5UJdh8gAMYT/dlNGUyKUD8WpZ45wc51o5PHOt
	oplmOXY8jCOwP97JSnhcPM3/9Kj49XG4RDElQsZgjl2jCjYvni9nMdLTRoK9e0lIV3c72Z+drOi
	B9IAYYDAHxO/Q/jeBCxL75Ng5DPpnAqseQzPK
X-Gm-Gg: AZFdTZcVDWvLvPYK1NnGcuRDfsNrMfYOJodXA82z7poaGC1jMLKeDDUOdPhBmanVsg0
	BzaMdHRI5Fdwd3iv99eWKJ6utsTKSVf2nYv58sTpp+tT+9qmITBmsOvi2MMP/1aAxuFzyQUoAec
	PreW59JRvihGH8W6GBKrR+YrStEn4S9idzrh7SpErDQ8khi/V03A4O/MobMXEwM6anN77S8lgDu
	RU/pMJLcDQTjivsasZJXWDGKDPqLEjEhaAu9bgxtVjp/eHntJwpdBnQavOA93quRPMYptlYuiHF
	oahWiKnBiDAvISKcJrYiJc+NCSE24nwWwCpBvurDi1j7UHLkkGcPQxutwf3crE6E106qZt1d7pi
	7Tu2VbbQJX91OKqL5sf9agPvO/JbxyjUvPxXKKVhFuyjFRXpQSutiYkH1svo=
X-Received: by 2002:a05:6000:288d:b0:4e5:3ff8:841d with SMTP id
 ffacd0b85a97d-4ea7f47ed87mr2876909f8f.15.1797418123646; Wed, 16 Dec 2026
 02:48:43 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207115609.384-1-charlesyeh522@gmail.com> <sashiko-outbox-253985@kernel.org>
In-Reply-To: <sashiko-outbox-253985@kernel.org>
From: Charles Yeh <charlesyeh522@gmail.com>
Date: Wed, 16 Dec 2026 18:48:32 +0800
X-Gm-Features: Aa3M54pYORQF-HT-qMKbne48hHHzrtEdDGEcg4s5EA2B8-UBNs0Ap-ZJSGEWHTE
Message-ID: <CAAZvQQ7iUa7bWGfxcFJ2OuBw3O1xRWOtOq2-NfFgfKHVabF72g@mail.gmail.com>
Subject: Re: [PATCH] USB: serial: pl2303: limit HXN bulk-out transfers at 1.5 Mbps
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Thank you for the review and feedback.
Please see my responses and proposed changes below.

> - [Medium] USB: serial: pl2303: B0 clears bulk_out_60 in
>   pl2303_encode_baud_rate()

Agreed. Setting B0 does not necessarily change the actual hardware
baud rate, so clearing bulk_out_60 may incorrectly disable the
workaround.

Proposed changes:
- Move the flag handling from pl2303_encode_baud_rate() to
  pl2303_set_termios().
- Determine the workaround state based on the encoded line settings.
- Preserve the 60-byte limit when B0 is selected and the hardware
  remains at 1500000 baud.

> - [Medium] USB: serial: pl2303: bulk_out_60 updated before
>   pl2303_set_line_request()

Agreed. Updating the flag before the line-setting request may cause
an inconsistency between the workaround state and the actual hardware
baud rate.

Proposed changes:
- Enable the 60-byte limit before switching to 1500000 baud.
- Disable the limit only after successfully switching to another baud
  rate.
- Handle line-setting request failures without prematurely disabling
  the workaround. A failed request does not necessarily establish the
  actual hardware baud rate.
- Review synchronization with outstanding write URBs during baud-rate
  transitions, since updating the flag alone does not synchronize them.

> - [Medium] USB: serial: pl2303: 60-byte URB clamp degrades 1.5 Mbps TX
>   throughput

The original issue was reported by a customer using PL2303 HXN devices
at 1500000 baud with certain USB hubs.

Although the bulk-out endpoint has a wMaxPacketSize of 64 bytes,
occasional abnormal 65-byte USB data packets were observed during
transmission, resulting in data corruption.

Both the customer and Prolific independently captured and confirmed
these individual 65-byte USB data packets on the USB bus using USB
protocol analyzers.

Normal packet sequence:
    64, 64, 64, 64, ...

Abnormal packet sequence:
    64, 64, 65, 64, ...

After limiting the bulk-out payload to 60 bytes:
    60, 60, 60, 60, ...

The abnormal 65-byte packets were no longer observed.

This workaround was implemented in the Prolific Windows driver at
least two years ago and was tested and validated by both the customer
and Prolific using HXN devices at 1500000 baud.

Both parties evaluated the throughput before and after the modification
using USB protocol analyzers and actual data transfer time measurements.
The results confirmed that the throughput reduction was negligible.

The Windows driver has been using this workaround for at least two
years without any reported issues. The customer has recently identified
the need for the same workaround on Linux.

While I acknowledge the increased URB submission and completion
overhead in the Linux implementation, the Windows validation and
long-term deployment experience support retaining this workaround.
These measurements were obtained on Windows, not Linux.

Proposed changes:
- Retain the 60-byte limit specifically for TYPE_HXN at 1500000 baud.
- Keep the existing 256-byte bulk-out buffer allocation unchanged.
- Preserve the existing behavior for other baud rates and device types.

> - [Low] USB: serial: pl2303: accidental executable mode change on
>   pl2303.c

Agreed. This change was unintentional.

Proposed change:
- Restore the file mode to 100644.

> - [Low] USB: serial: pl2303: inaccurate commit message and missing
>   workaround rationale

Agreed. The original commit message did not clearly distinguish between
the USB endpoint maximum packet size and the driver's URB buffer size.

Although the driver uses a 256-byte bulk-out buffer, a full 256-byte
URB is normally transmitted on the USB bus as four 64-byte data packets.

The workaround limits each submitted write URB to at most 60 bytes to
prevent the observed abnormal 65-byte USB data packets, without changing
the endpoint's wMaxPacketSize.

Please let me know if the proposed changes are acceptable. Once the
approach is confirmed, I will make the corresponding changes and submit
a v2 patch for further review.

Thank you again for your review and suggestions.
Charles.
