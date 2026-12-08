Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748081;
	b=sbN1CarRPZJpwT48i9rtS8pAAB+VvsCXGPmAZZK5Fzrv4iAj9IkmMwrFa4JzSEZgFyVW
	 q56v5cJKcS295QFTGUtAK8IdnXC2wMmY2KVhnrtzzK/mMoW9UvoZRW2NIwLp3HhuNppQk
	 k7cj3aYi716HIXeNIUbfdqQbrR8Ih7+9Z6qTaNzeuLSVMj+0dF1bPH0zBhu11adCN/3cC
	 m4D5dTmJN6fQyTJRJ1tbgPWXfSTyKrgs5cPnh31B7YLTE5Zy/3p0P39PW8mpKO93Y05A4
	 XPI+jdLmLY9NLY5np3QR2SzI7e3cCZX0q47byu80itb/s+LQq+23hH4QFBQ8R8lwtdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748081;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Gm8/4ykz2vDriiH4euey0OFm/cyiM/genx11onmTKJU=;
	b=Q9hrqonZnpWZFqMxaergupWaqX42bRhhQyr+YPTQyd+mg0ka9bS6DUcvCiOdckStH+Ru
	 AxDELukmJXk/e6Mase9ptj95GkchAnbKnG4LcjGMHtGA/TAsr26Y5rHfxaUSbaebxGool
	 0ad7F/Q82Hui/K15GRK6L/qUqHV3kYy88O5NRggoqCPCIaZ6+XL43RnFwNf1gIj/sYJuF
	 QaOAXbP3n/J0uyFvWtbbeKaY7frLlPvg1ST6Tg6R5/8FmOWUN2rwu4jSrAqopjPbksQQb
	 xrGKsRHjfjgcdZZDhlDt9deYQ3J3GaQ25tqsnvfYUOtJP4ssuUn7qTO9WGWOSXwchPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b="p1/QY0P6";
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41915606A32D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 16:41:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41915606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=p1/QY0P6
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-949680e6d83so4072185a.3
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 08:41:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1796748080; x=1797352880; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Gm8/4ykz2vDriiH4euey0OFm/cyiM/genx11onmTKJU=;
        b=p1/QY0P68fFcRnLFdf/mctFdT2/Ppx5rTNCbiuCjRGxQR4b4v6IlCVTvg3Tg2CAUpC
         pkoiIQqvaSirKzhTpJC46EVfPwJxef4tIdWzffZlmChdmYpbnDdT6gRgDgxhfp/zVCgx
         w9mfTMWA0U2CLTfcxYdTFVML0IoOxso2eVWaSHX2yr5ogcJNMMbdBuABKnnO/+l8lkOp
         tyDY7rHlJUH3m6LpnL8VwU35Z2a11Oz3Y3xqjkIcZ/lNaEjSYBtTxozVyq/s9ycn1MTY
         uVr6E2BE39uuqESIUKcvM3bgSVX1RrpmgC+uYr+Ub6M0sU5NgNuIL9irO57KmlOIR5y3
         Lvpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796748080; x=1797352880;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gm8/4ykz2vDriiH4euey0OFm/cyiM/genx11onmTKJU=;
        b=a+bsMMtFPIFcXJ8ZO15VbsJxI83l1q4PkUGP8E28lMY/+BQz2USUr2EGhDiJ0H209B
         rbCXJt40c0AuHALPPbzPiZFWPxEAoA/5pJSCN2H+doYc+fdXAKD0yscweJ6zp3U36Ew6
         dM0h7IihhUohPVNuNnDC2PC24qkDV1+qJccMbpilAXU7lhvr9ZDFVINDJes5YjIU97v/
         WYBRVDVqBmbMiI4REutD/eu5H9HXGh8doI72eIbq42LPgvgXU00TW7fRATMD6m4/mfAH
         V0Z+DkOJeZXAhB4fXG9ZdmMDl/UBEDJ85Y2IxsS+WMFqAfF7dPfbx/342EF/ViLgm/t2
         ArcQ==
X-Forwarded-Encrypted: i=1; AL+hErFtWjgTO56b+cYy2H5myak02FUxYigdXWQ7Ca2cjuvy1RLXrs90GFIBWCmUj8Eg7S2ijC4ANbty+Mc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/tJHdvJd3HGTdKV5P1XRVZSLkw0rXftNQyRjgMG94QjxeSqdlo
	S8O47qkpBgzIIZCnD9j6azWd7V0LZSQw6IWyqu/SoREGHKU+y9h9IGAfmp2oPxzHEA==
X-Gm-Gg: AZFdTZebrjUWXRG9doLofPdZ4JlvE5Jt7kIYmi6w1U7C24DzYVh+XPNKMsGuzGRAMHD
	XwYiZRmC33wzrRnF9jrT04phZNcm91xmfhfR48/0FUtxVOAVadwLsahPga36X55VrrN1VCCOjet
	2xYrsacYqkZuLXxF7jJrVS9x6lcmbz782ZRS90MfBw0EkoMxpHaNnchjMpVVa7ThW1MJst0KFsb
	D8lOJmkV0WKQjqaDGeXXzHg/C0C1zjxymFd2c/t5CdbVN2vWHvB1vAnPMfCJyLDA+Afh43JqNEu
	J2qf1e1ZBJAeMFtz37TkYnc9RxOb8cHHrDCYosRzCHfblxHBV13eJmZIpzmD2zcyNvlWddEKh58
	LIeVbSOEya07T5MitgW6K7n311rdrfQb3sAnWnoUHig5QwP9a46grJdWMvrIr/D93rjpuMS07wv
	7K6oqRcJ1xE7pPxQpwxqOnCJkWEv1mw/9dx0Vxtztb+MB3NdwFg7+Xgq1RbvsRg6ErhyDki3rl0
	5Nu8gyVyQWBb9/do3PhsMUV7A4hZNUvrFDliiDm6R2pnBT5hp3uvg8oqU3PmuQBoY5PMCe82cki
	SMODdpslBM+6s1uatPAlCt+W8VTL
X-Received: by 2002:a05:620a:2954:b0:94a:9a6f:a9d2 with SMTP id af79cd13be357-94ac2f44cb0mr11614385a.46.1796748079878;
        Tue, 08 Dec 2026 08:41:19 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::9a34])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f49daa4sm1208412985a.16.2026.12.08.08.41.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:41:19 -0800 (PST)
Date: Tue, 8 Dec 2026 11:41:16 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Mateusz Sikora <ms1qaz@gmail.com>
Cc: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Oliver Neukum <oneukum@suse.com>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/5] USB: core: add helpers to kill and poison several
 urbs at once
Message-ID: <d4ef5b8b-726b-4ad4-94a6-3d93ffc120ac@rowland.harvard.edu>
References: <20261208160626.17200-1-ms1qaz@gmail.com>
 <20261208160626.17200-2-ms1qaz@gmail.com>
 <981d4d69-7636-48d7-818e-3968f17fe290@rowland.harvard.edu>
 <CAJVRaEUaMBCnxB2zFup-siSjEW4eOLvznLZeXOHDe1q7K7F8tQ@mail.gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAJVRaEUaMBCnxB2zFup-siSjEW4eOLvznLZeXOHDe1q7K7F8tQ@mail.gmail.com>

On Tue, Dec 08, 2026 at 05:27:32PM +0100, Mateusz Sikora wrote:
> On Tue, Dec 08, 2026 at 11:18:58AM -0500, Alan Stern wrote:
> > But it certainly does matter here.  URBs should be unlinked in reverse
> > order.
> 
> You're right, thanks. v4 will unlink them from the last one in the
> array to the first, as usb_kill_anchored_urbs() does, and the
> kernel-doc will say so.
> 
> For the two users in this series it narrows the problem rather than
> closing it: their read urbs are resubmitted as they complete, so the
> array order is not the order on the endpoint. With 32-byte urbs as in
> ch341 nothing can be cut, but cdc-acm reads two packets per urb. Killing
> them one at a time, as now, has the same problem with a frame per urb
> as the window. I'll wait a few days for other comments before sending
> v4.

If that is the typical pattern, you could add an argument to specify
which URB in the array was submitted most recently.  Then unlink them
in reverse order, starting with that entry and going down to 0, then
starting from the end and going back to the specified entry + 1.

Alan Stern
