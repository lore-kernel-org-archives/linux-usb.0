Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797083738;
	b=gRTpnsMSaG6SdWlRgdOB7fz14YO1efJ4hPGaJWJC6g5DtMFIbQvkg1pS56WmSBtGReGe
	 Ma8ZGHf6P6BrD6gunJVSAY+J/l/tkfQB7jKsqJUsl37/EM1w//h36kt6T18tbsNSsh6bJ
	 5gPFOF0+tyZgKJXFUlYhWqJy2hgtM1ss9U9ghBOf2vwIUb5CBC8UfhijUg/y+C9VZeata
	 O7HKk4YtO5DYdhyCC3Bt/ToYojfW08LRAxpayk78mdFZLS0d3dZq0Iy2zWFtTzQncLhqx
	 tIMI7CteaJafU4UVupYT3+i5oW3FzEsR0J2fpGOV2tTXBjTw/bwCsDTVpo4q/ajXtlw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797083738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=Q9fZvDjFLtETYPjQLwIGjlOLBOMlaupFf+aVeKco22U=;
	b=xsCi/HMjH0LzN+g0JRCYLsNBymTEiZaKgGhaHGPWNAJEiH/dkKumuOUJBelkwsS5nQU8
	 s/wJbVYu0LRisG4ADYHBc3UDxFwNfCPXbR8J+k8aK7sFjmuFpWySFKubuOxPQiv7CNqLE
	 2nThKMu4UW+kCRCVeaa5xMyZbyevm7788ZMfX1N+VzupjJ+UmR7fXwh5HZlkjpsZLGL5v
	 tIdTnJ2NEANKs9iIjl7WPxDcSRpK68o9z4CFs4d8vrjkXmJGyiOM8osZfmUbFKCfJz+3u
	 P2hFizik9ynbNyVJcNMMQNM376ktCc5wod+Kjy61LvH2p6SAMyPbvb9HwycqH3nbczw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=dev.si;
	spf=pass smtp.mailfrom=dev.si;
	dkim=pass header.d=dev-si.20260707.gappssmtp.com header.i=@dev-si.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="Y/hRQPe1";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6AA9606A325
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 13:55:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6AA9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dev.si
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dev.si
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dev-si.20260707.gappssmtp.com header.i=@dev-si.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Y/hRQPe1
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so1169112a91.3
        for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 05:55:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797083732; cv=none;
        d=google.com; s=arc-20260327;
        b=EmwctEB4XpnOxOirkA50cjPYOqiOjJEzXJDa+UcLWcShhpjzVuPeopBzLfN5/VhwFb
         QgSErbZvED4J+Ctaj/G9xeZsl1p6aH3tDbfDHLqvIrd820F+PDaBudSYTw+P8tmJDgTm
         BfUyoFAfRCtALtVgyXgCR7k/KYZqC28nicTR3LGRKTEOBV/TnlMZ06IrpcTiEyimGLHz
         pvxSIe/Oz9UhEyvRVkyfa06pYmJr3OXijtRCtvbPwJelD9lFeM+cKgEh8CdsiF7p0+s+
         cvCTYPy3JvH/yuJ4o99QDTWgEObSMjkLE7we/46H6T5VK3jZ4uHMlcOdNsO+vt/asRzQ
         dy4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=Q9fZvDjFLtETYPjQLwIGjlOLBOMlaupFf+aVeKco22U=;
        fh=eEYadGRu58FfuEq1P9eGDTvRdfe0QGEN+mDCKdzSQ70=;
        b=DscSgouyFrmRI/VJWLPUkt1qm+1cUqsjRofQkmV+wSkRolQaMYR4STvsFOS+HBeN05
         RIQy6BGEmYTwJh/zsNw+yGH8y/9jSR0UKHJ0iszehg/SoNZzpngNrE4b6OsBZ4WhZdOB
         tgAZgITFRMB1xc+/DAHUFY8YZOD9w3zfAcE0B6dp+DSsDVpO/C5hTVkhlwgTBV2udseU
         kY1sEdL78Y/ZFsMtV2qt9gmmeHC4zbZVtZIS9NSl6a7YWaXv5oMOGWenT8yaDSB90N6h
         yaNmRj21ywneJG0xqmX6NktgPJD5BoHDSxVJGUnqr15JWjZYDPl/aVAU2XwYw8SvpUyn
         FA8g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dev-si.20260707.gappssmtp.com; s=20260707; t=1797083732; x=1797688532; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Q9fZvDjFLtETYPjQLwIGjlOLBOMlaupFf+aVeKco22U=;
        b=Y/hRQPe1fIE0VEoj+ik5NDhhj0vKO54Fy0uhHgvZCbCP244s0bTLqNVRdLeJ2DJhaa
         FDLOUEHnua38MX756hSISzBFzraiZqhefGiEFdLL0iLt54H30hOKE8DucGYlPtYOktdV
         GQpBdO1AhoBTD5yhImtc4afx3W9/y97ewPMT3VCaUa7XtaHlbt7UqJkTr3CfXaR4/VCP
         7L5yz7FeYcx1tZxZlHkxu/Wg4S/n9O0aW52ojfhGp+ctVBUhs0/wQjfT/jxpa3WHJwKm
         C1IjEdXVMi7NNOjr1M3s/RbqIOQd+kTpaJT1lfJ3LazkNqQD6jeT1uXiO0ENg8ujvVkh
         NE0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797083732; x=1797688532;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Q9fZvDjFLtETYPjQLwIGjlOLBOMlaupFf+aVeKco22U=;
        b=E/AQgbu9H2DVSKI27TskCJBK1s+AhMrn5SJyEY0ty1r5Vdobit+hPWr7hmhqrVPuhN
         g4QI9nOawZEG1x86hPRfCcyQ7C//BDMkyDnmqXg2/5IiPqXbSVDgP7VnK82929nEE1nE
         XOLGQwdbbg8JxIrfWhnnNfQod3HnMsYvPUWn9s+43Ht1Hvczwu6A45/zRuB03IH3FYhT
         Oj6oYQXUVfB5opG4YYqtwy4YDwEkAtFuSxlulnaxkkysbwlv1bZ11Rv5rhDifyMRPvcv
         VA4KlZA9aJIUiGg7zQfqm9wL3WoNbutufISkUN+DD6dwfdt1rAgf/fHFJxkP2HXe9ayk
         xPgA==
X-Gm-Message-State: AB4q+uFEPJgCqfr0IfJK0paivoRCfUeabZ9GTMKq3eDMM97tCCi+Qfwm
	tVBCy1fSa70YhuI1EP3cMTolqX6st0sscM9IMhVEs5bUzoWMf/IfqOGXRSDAw6BQE2QyU4zwYp3
	LHk7bXfrHuB4jI6JJpZ47r5cv7m7Pt63oOSZlPBa5
X-Gm-Gg: AZFdTZdFhzcl2s+AW10F8nM9c4Q+Oe1QhRiSUnOAUz839KzeUZYbPcfXbhV54Sd6v6u
	J3L1ILbo0Kcpbj1fg/T6+nw/EaRxqX7Ysrrut1IqznoPYOsQhPmpv9xDUzBHLH847BV/qsOkHNF
	U22RqbUZACJN6WtNjx+gGbSI7qKxD/f1HMVOHeAIEC/+3S8Abh/2jYZ5nVH9I+S13nar8cs/iRl
	61IUvFxTezXJAajLeTDDspJzf/Dl5Xbh/2FonN51plmygv+vBm7o3UAeU+kgDZisSG4APwlfO61
	wUFN9/c3b6rXai9RyBMNSZ7yVnks5TvuQrCAPmsDKMJqibhnyyeHEMuQ5Rpp2+IsXe9SgJLiaDO
	tscqlAfENjLZRPhS/xT1uJFaC/iHJ0ItCOUHI
X-Received: by 2002:a17:90a:ec8d:b0:3b5:728d:2d18 with SMTP id
 98e67ed59e1d1-3b8e9d2bfcamr559754a91.2.1797083731809; Sat, 12 Dec 2026
 05:55:31 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 12 Dec 2026 05:55:30 -0800
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <CAMvcdZRwPpfwX7YY7cs1eraZMghirkn0Yw8+f4PW8r_UNSi3dA@mail.gmail.com>
References: <CAMvcdZRwPpfwX7YY7cs1eraZMghirkn0Yw8+f4PW8r_UNSi3dA@mail.gmail.com>
From: =?UTF-8?B?RG9tZW4gS2/FvmFy?= <domen@dev.si>
Date: Sat, 12 Dec 2026 05:55:30 -0800
X-Gm-Features: Aa3M54qPquaycX7ytcy52mu92c2Tnm-XlMQzg46J1pjcilQ7rn-7T0WCLncv2n0
Message-ID: <CAMvcdZRNqT8LfxVFAybqy9P0X=j5XmscD2rA+OQcDWvSpf0EQA@mail.gmail.com>
Subject: Re: [BUG] usb: typec: ucsi: Lenovo Yoga Slim 7 14APU8 rejects SET_PDR
 with bit 25 set
To: heikki.krogerus@linux.intel.com
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	mpearson-lenovo@squebb.ca
Content-Type: text/plain; charset="UTF-8"

Hi,

One additional finding. I repeated SET_PDR 0x0301000b while the laptop
was already a PD sink, receiving external power, with the battery full
and display active.

The command still returned EINVAL with the same UCSI error 4.

UCSI 1.2 section 4.5.10 specifies that the command should succeed when
the requested power direction is already in effect.

This makes the rejection reproducible without waiting for an
intermittent charging failure or requiring an actual power-role
reversal.

Thanks,
Domen

On Fri, 11 Dec 2026 06:46:19 -0800, domen@dev.si wrote:
> Hi,
>
> On my Lenovo Yoga Slim 7 14APU8 (type 83AA, BIOS M6CN44WW),
> connecting a Samsung M7 S32BM702 over USB-C sometimes gives me
> working video while the battery continues to discharge. In that
> state, the laptop reports itself as the power source. Reconnecting
> sometimes restores charging.
>
> Writing "sink" to /sys/class/typec/port0/power_role fails with
> EINVAL. On the same failed connection, I sent two SET_PDR commands
> for UCSI connector 1 through debugfs:
>
>   0x0301000b  Request sink and accept incoming power-role swaps.
>              Rejected with EINVAL. The laptop stayed in source mode.
>
>   0x0101000b  Request sink with bit 25 cleared.
>              Accepted. ADP0 went online and BAT0 began charging
>              while the display stayed connected.
>
> The rejected command logged:
>   ucsi_acpi USBC000:00: possible UCSI driver bug 4
>
> Connector 1 reported GET_CONNECTOR_CAPABILITY=0x33e1. The raw
> commands were written to /sys/kernel/debug/usb/ucsi/USBC000:00/command.
> Bit 25 is the only difference between the two commands.
>
> The capture is from NixOS with Linux 7.2.11 and a local ucsi_acpi
> patch that assumes UCSI 1.2 on this model when firmware returns
> VERSION=0. Without that patch the driver probe failed with ENODEV.
> I also reproduced the original no-charge symptom on a reconnect
> while ucsi_acpi was unbound. The cause of the initial power-role
> selection is still open.
>
> Would a model-specific fallback for the rejected SET_PDR command
> be appropriate? I can provide the local patch and the full trace
> if useful.
>
> I used OpenAI Codex to assist with the diagnostics and this draft.
>
> Thanks,
> Domen
