Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797564507;
	b=5M+ZU8uvdnknK/vXfVYXYLVCla66QTUIK/ifVyWDqjiBoJLX/QSMyl4avg6QD8yD5ik+
	 8rO5azs68O0BRMzrwW3sovHERb7mAwbb8GMWift8Fvpms2EGcApvT4G8qSGYEeFBfIHvS
	 odvempQrZXlLYpaK5Wv518SSCpWaCuSp9O2n/unheSNUhHVJDfb9w89puu6/NzEAJcNvu
	 Inx7XsTVO5kUtDCNiD5L8q18NatPA0xlYDyYLIRPZMN4gNmFtCK1yiHtpcJs6yPJSlndY
	 2Y+/GyVUR6duaLc7/qnd5k28b8RLgxVrCyAD7IqVXRkH9NU1ZWaZT5aO/SXEhEz67LQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=154qR3QdjbDG2nyb+3QFMfShZPrrJQd5+SKVsV95o/g=;
	b=Dd4dezI5wL1Q0ub36IpiN7/HAunk1uIpero4nchtF4Vow5kP9oY/2pt2GqEzpIXBxXRW
	 PxURC6La2u9L2Nyjrivg2hs1LS/nn6vcMCuffZE7mdedcsCGvshsyU2qDe6PFyO/NkKR9
	 a3FYXTGNWsVYhNrhHBfGHMJOpS0ed8umKgzOSowXgW5s+qFnBjl0EiyWQyiNRmPfCn2nS
	 fcj0Zpo+IeytgLc9FW92cxqFkWs4bDWk7FYFwMxsU+q3im6XMidsCHzKUBQsXWtEjbAP+
	 TvqCWWo6Ey7Ec51NHe2yasmBW7H0mRujdHhay0tuSE76xkmzgyf9nEXvZTHGyvI2oig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HlmqLwBt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.174
Received: from mail-oi1-f174.google.com (mail-oi1-f174.google.com [209.85.167.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23F83606A31D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 03:28:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23F83606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HlmqLwBt
Received: by mail-oi1-f174.google.com with SMTP id 5614622812f47-582f369f7fcso556876b6e.2
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 19:28:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797564506; cv=none;
        d=google.com; s=arc-20260327;
        b=oGNDcJ6zx58rDklAeFB5A1mxnvOlBrLe9LmLOC41z5tPZNDniUBc/7dNxpb9FXI6fu
         5Qra9miNSzXfinBvchVCO0dZjiTYQA9aJ/ZXdxHBVtlIq504sUdDNrMHzX6MihUqO4hy
         cP4zCeGBCF6EERVcG1dQWewZKKee7rUdsKj3AsLwbPMDrx8In9ET+ng8xixvYCPFUCis
         8bJZ/kwnRzwFRzT5HNCPvQrNMCwe9a1FGJDCZjozUUdvvBUAMqlS/x8RPI2h24IVF/+i
         ml3ubXRY0dBwv/As8Kr+K/paRDfj2PyZv/qyqtSvjZiZ+BbdEbHHoKEiM0yVlnuJTeXE
         5eeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=154qR3QdjbDG2nyb+3QFMfShZPrrJQd5+SKVsV95o/g=;
        fh=m/QAbZ/IrCqwpy4SA82OUCzHPaPly0TLz5zXYzeMh20=;
        b=nzyRutemn9Nc0Pswd+KtHHn/WhBJ0LX45GjKkRFDbbXpeaG0ZZBWnJ9ayezNydVzi7
         rc4hfOuQGsLNNt2lYHQVKxKTOIc7evkqxSkdvq1m97kmHf4VOK/gd4chT/z2NqegsDfV
         8h8vNmlU7YyS2P7vgj20aTBnK5EUMOwIFFExp6sxsxZcXwSTwgOHLpoVy/eRrilqMkL6
         zBUzIJ26VCftBUMJ3ySzU5KMZukhv03L81JfDO2fD5CbaOvW77KIdLWzN+zsNDIk+eFD
         tQrW86eM3YVb2sTm3u8wwZnbT0yrqoeD2RptNVYepqwJauYwUvaoAUSvS1bGxpmJQ+XX
         63SA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797564506; x=1798169306; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=154qR3QdjbDG2nyb+3QFMfShZPrrJQd5+SKVsV95o/g=;
        b=HlmqLwBtrwrpp5aHIqBm+RUa4Ke4aoK8HD+V44N0EsUkNX/BOnO6JkZzWY8W9+YKpn
         7TTg91zJCXaXSIRLt21Kmr8g/f5+fQfcaldVctGkAFsU3O/XRfoKG0FAVG0ud2Zzd2W2
         33mawKEP3QIAsJcArPmIxe0cm51Xs7FVfZZGDHy890usZ42oNFSrMfhm97LX9VbL3tN1
         DRTQoVeX/hS5ADejEoOv9X/5uzxdL8mF8js9Uv4zujpwvOQ6K0BCBaio0AG5IDLBH/sG
         IwK9VqMF5mu0+BTIF+J48KN7Y4EA9F3E/9FT+zIT/AL2YQXQn4+E1XYUo252mMZv+ETc
         M1ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564506; x=1798169306;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=154qR3QdjbDG2nyb+3QFMfShZPrrJQd5+SKVsV95o/g=;
        b=2t+mXevwax6CINaxlRCDDDT4bV2TfT1WSibK+7Sv+88qNYlTh3SSQt0XiRwgBMCWSa
         wUkk6UlrYLehX9kPFfjIkB9EITVlyTknpBNNeLZNqDGp7EBjLBwasZ5CHaC59NjoQEFK
         jYzttDmBospzT2DsFenwPkLu5kTEwOYoufxZmAudf/A61D9GLXgxmXk2s+En2ONE4W3i
         9JFRw/XofxaebYmKjf76Tt2iFIrKQxvy3zlgj8g8IWSv+NE6mOk6qSzhvQSHAnECeg1z
         xUY2egQqQpG2TO5QM6eJ0FRrDXelre3GtbFjol0GnHvtCh+/KqHG/uXpD7hrP1M7EcwJ
         Csjg==
X-Forwarded-Encrypted: i=1; AL+hErH5j0vPnZo00EAAitG0JOgAfw+/N9osk9oGoEz3QsdpsCpXx6EX1cKnHlUSPn043bF11sAn8+fHZwQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5QmDBuHaX75zVuVupcVm8KFDqlivinrj/J+n2UgneyhZJ3EEw
	Nef+3TtvNOOoMdtnVFJilqaP6B4uURIHch/6SgjFKK4E0+/2xkXnOqL3YTWhhDMmZmE8Rcm1ngr
	qszJ6mib/1C60Vvhm8+LfFgLjz3XjYc7Y3fmZRwcP
X-Gm-Gg: AZFdTZehUBQutjhetNj9uET/Qi9JxGfS1b9+X46iZjiWDFdv9+kYwpOzk2Bz2+s4yfV
	4EcazxwoyRXpo/R+B7q3qWXJ8v27MACTngtNoEt89g89XoObHktcBKpsBnExzdL9F7e19mLn+w2
	NLGBiK6fP8lH3YE6PkBxzcN8uJRQci1qZ9vAA2E7AB6BBbBdC7wvUyrrnA/mVrwkhPU/+Ernrev
	ijIm2qi46QsSSwuC3B7+MulCUbD39MtXUxnPKDDRHa1V06ynpsUHmP3pZ7ugOZS/Qo5DB3zm24Y
	bJbs4m2sqBUfprc772+UQEaD5VnObLoM4bzuhqexQcDTkMxK/JdJIFfEo16B4XMecKBANRVj80D
	ZZX8LTgIrbJ6ChADniGlQgKpZUfVwdgF/nTGZW4NImjYHtzjj2IQNUFZNdZtnkVV4s0Gxs5uojo
	wdmlSkAdRTk52G
X-Received: by 2002:a05:6808:301e:b0:567:caf2:9540 with SMTP id
 5614622812f47-583bcc3fd04mr743818b6e.1.1797564505589; Thu, 17 Dec 2026
 19:28:25 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215005556.1027675-2-rdbabiera@google.com> <ayJmmix8z5syh3DH@black.igk.intel.com>
In-Reply-To: <ayJmmix8z5syh3DH@black.igk.intel.com>
From: RD Babiera <rdbabiera@google.com>
Date: Thu, 17 Dec 2026 19:28:14 -0800
X-Gm-Features: Aa3M54qlinE7HnG_gzoRgkOLcmgQHI2ld5y3sh6ujcPWYnm8n_rwnHRefNmG6_k
Message-ID: <CALzBnUGgRe_Txx2kF7+ZnUYHLTR5FOt7ywmadvjbLUEE9kJLZg@mail.gmail.com>
Subject: Re: [PATCH] usb: typec: tcpm: stop VDM state machine and skip CC
 updates on detach
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: badhri@google.com, gregkh@linuxfoundation.org, kyletso@google.com, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Heikki,

On Wed, Dec 16, 2026 at 2:23=E2=80=AFAM Heikki Krogerus
<heikki.krogerus@linux.intel.com> wrote:
>
> Hi RD,
>
> I noticed that sashiko-bot found some issues (I hate that I have to
> always dig out the sashiko report separately), so I'll nitpick a
> little about the commit message :)
>
> Okey, so if I understood that correctly, there is a race condition
> where the VDM state machine timer is left running after a port detach
> or a hard reset, right?
>
> The fix is to introduce that helper where you cancel the timer and
> reset the state machine.
>
> I don't think all those details are necessary in the commit message,
> so please consider making it a bit more shorter. I think it's easier
> to get the details by looking at the code, at least for me.

Yeah, that was my intention with the patch. I agree that the commit
message is too verbose, I'll send out a new version with a simpler
one.

As for the Sachiko review, the stale tx_sop_type affecting
Soft Reset should be covered by Alexey's patch with message id:

20261118-tcpm-soft-reset-sop-v2-1-b6decdc95e66@flipper.net

So I think the fix can remain targeted here. I'll send out a v2
soon, thanks for the feedback!

Best,
RD
