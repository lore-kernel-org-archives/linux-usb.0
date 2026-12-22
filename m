Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797901035;
	b=E7CUuBq1Fe0oZq+GMP3rJygKIBXFhQ4ekdJ+M09LRpfiE0GmhX7iFjiWjfzNUmSMBqiB
	 yxvb2UOhO1aXPP4wNvpeflCSKEHWjz1ZD/A3Sh7bt16B6Cg6MHJDb90W0Knnqpi66W0Xk
	 6JwhIxEBJE4NK6YVPTzaOlEzO2gWX2UcSutcs+dC+3QxPHkFwbt4/9M66X0qTQV+Lvz0u
	 3BSQtHOWtZTeSEPctynsUhuP5Nv/JPOo/QYPvXvw7YVWFnzbW/EE/P1tdcbq4+byIgqvI
	 6zxZS9KciOpPqD0S1fjquRSQ3K4usHlchJsnV11QWSM6syA4KX1oDMmVw/mu8N0sH6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797901035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=GJD8CG+sZfP9ZYap8ZvWVWpJjbStqNEqtX/WHs8rnJk=;
	b=c4weAXgK65IjDKOIvs3XpVp8iMrj4qIEy40eoTGBC3Iv1TegB+F8YdABN/9lp3eNUr5p
	 6PoFXKZQSXgUSDQazWus7NeqODqZAluOLzSQKzyETFPVk0Aa8dMvcpfsyjrIGxIf6Htyc
	 fTWdZRmFHlgJXOsTIDALBDW5nY/frH3eVscmRlHTZ1F3/GtqY/F/VLRs/D0r/a/aW+W8g
	 BJSrzTqput0L3WMOTtMQuF9F0dKp/znRSy35euRpLT/lXsSf3RcEqG3A2VFZPLAJtxBeb
	 jCnl8dXjb0vwVEvJHdlSvBBMLuwKY4+ZRK2vbvcR1Bw+SPcFJKPkUZD7YtZbp3GYB0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Db1hXLTx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97798606A334
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 00:57:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97798606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Db1hXLTx
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-952643d2dffso24731385a.3
        for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 16:57:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797901033; cv=none;
        d=google.com; s=arc-20260327;
        b=EA1WNsk0ryCvaPzuEPzFJvxfFpCc5D+3vuYLgTs+tq49/mJc+1+4vl7L8uITn6VFFG
         jNR8ohfbN/gtXZbKe5zA2ziesKMVbdkS5tHTBv8Rlu6tX+8RZIMcJu3SBgAJSm4iKNF6
         RZBvMNj9GeAA2D5SNd24Zh30TMxC7rFqAChUPJciDP585FAxa3+hFsgoO8guPiKxL9d6
         1kciJZyggzGjUrHeY7Pg2mTK/tw1Yk+HJUmCtcgT3qm2n6bFL7+g6Kjjy/dkhY4AEjXN
         vSTXuwSYPg8EpfDO02OjPKvUuu9VusNkYi/P52JW0M9BYSRrY3j7ktNjt05l/prZImoE
         uyHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=GJD8CG+sZfP9ZYap8ZvWVWpJjbStqNEqtX/WHs8rnJk=;
        fh=HnBzTBe5l+JDtQvZ6h0uF3mIAYSbQgqT30XhqC9apjg=;
        b=EA+6zJ+Yff8dVi9pooF6e8slQ8HTVQ583d2JDMNyJ2M/qUCJJnvozUPiSeEdRxgRc+
         /iKzs3ODklg+euI70CimrQYDuZPUm2SQLQK6JFrh23QAPa62d6nKjw4lfM4FJwZbh98G
         txC3VZ5HPjLddI6WzzPS0pJQ8tdTFJxbJvIlOVTXQpQBsRWlhSNnnkRT23jfs39BOZTE
         lrktDn+jZXWtMdrheZZ4gDlmaUg0O77O84dUi4Ziv/H/+aqYJS7IoqmRVROhT2bLGuWf
         sMbRAOw9hklVfnCOgTpjd6SxmDyTmnPqcEFG/Iah7BcJfQ07OQXEbH1KGylSwYC7az8a
         ionQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797901033; x=1798505833; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GJD8CG+sZfP9ZYap8ZvWVWpJjbStqNEqtX/WHs8rnJk=;
        b=Db1hXLTxPRq3PJr3IFAfX6AKdM5FbXAZ9x5grE2jdvnCutAzL0c5uilT9zG4LfZub9
         8FZ7ZYkXr/dEWRURuOyrPGP/cAmB3Py1kYHUD+gEXQ629HApd1TbXhSXZ6jR4ymyiJxY
         RaHnx4E8KDq97PGPwSMnKf7WVltw8sHLrNj0fFn+g4PdO6963gUryJ9UV6bG9PFYdAh5
         7K49lBLnM2US0zsairLa1eJn/O9vKvzJzzILQ0QKdKib7bWSQDjDzpRZmcIACbWICDKY
         4iCa27IAge/fWIJriOpYCCMW/pW1haSYvX0Hx1sC6ebNyIJXvYQWoFTu+yBQ01FkgG0Z
         FFig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797901033; x=1798505833;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GJD8CG+sZfP9ZYap8ZvWVWpJjbStqNEqtX/WHs8rnJk=;
        b=j7+mwxiAM5vPMyOoOB6NZ0VrqedNzwq+QCcOnJW7ZgNHAvcfoTgdLWatzdImnmSGya
         0v8wzGaUiEu5j5Jxf1DET3QzxknOW5W8Ua1apmc5UyPap0oBuQWNaWc2wEc1K71nZXHE
         8EXNdyD+74kvOvwUKgjubsluervonZDJvO+x7aT6WlNPZ+yxTIBJh0Fq1CFt2dPg6LGV
         2JYBq+Tk0FXknEQr+1Gbf5qOtf/lwrTfWFAixR9uNxe25+PAnIY+BQWPrw7N09rlBS/Y
         //wz+IFqC00f7fhpP9ycTH5jSgve7rjmy1PM7qMGqMzgVZll19PDaTc2Hrc21UC29atO
         33Vg==
X-Forwarded-Encrypted: i=1; AL+hErGZZkchh/bjXE/NZ+p+X759jw8OVytdKHVYgWynCtpy0tshhL0OiJ4z0gXcMREkVdwnoLxxY12mfCE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLe2laCRpjkL8OS6RFc20VeXm88uG+YfyRaqhj/vcDCofIkvjl
	5cgDCbEJsc0euuVx7GnBGbrPJ1oFrq0J691lAdYn5c6dzVKazAhnFUt3TdZUgRLLYOtLg1hCa6+
	CH42gqoKNsaAXgZMCStXjxP40b3/B/BY=
X-Gm-Gg: AZFdTZcZdydlQF4ZNnGmPg12j5uA+ZaAM58SFlTlL0hkdUkYvFVX00Sqk8JjB9rmT2p
	xtmaxXh2FxxoF1NVf5iEIKYsUzIhvEWbKO3/62Nw6l317HSI3sGrhgJ6Ltd1qxqTYuvlKq4fAp8
	FFT71XbHs9UXIjmcdYjnlwh+VFNO95yoBrP2V48EObw+LII13xPqOLvoSavgIDg1zTc8H4Cjz88
	XSScnFEM+9+/nC61r1Co5ovE/5ebHLgafBZU7vnYWtg76reHe/L8xBIBagduH5HeYYdQBN1vREZ
	JWgwgveslbPbmzyyi5No0fklvcg0fPq3/Jv2Zh2UNJkzFEcapgTaYtHpOQfNrbpoOA6MY6yLbL7
	xkt6OdIm+/b4VgFIiCYmxHLEHM3CKGVkDXAh4KikArfxUgt8sHHuiEhHBNRs=
X-Received: by 2002:a05:620a:4606:b0:955:7112:729 with SMTP id
 af79cd13be357-9562c1f1af6mr59637385a.58.1797901033451; Mon, 21 Dec 2026
 16:57:13 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221104316.7654-1-j5musyaf@gmail.com> <e542c5bb-e5fb-4246-9075-62b26cfc15d5@rowland.harvard.edu>
In-Reply-To: <e542c5bb-e5fb-4246-9075-62b26cfc15d5@rowland.harvard.edu>
From: Hafidh Musyafa <j5musyaf@gmail.com>
Date: Tue, 22 Dec 2026 07:57:03 +0700
X-Gm-Features: Aa3M54pyBh-sXYZpQEsXFsls5aniVDlG9tZFifvu2q2_K1IEJI1ViGp0DcLrdDc
Message-ID: <CAExbPXh30Vo7BG+DhE4pmufj5QAOA6-eNkuzbXSMVx5B-UUbxA@mail.gmail.com>
Subject: Re: [usb-storage] [PATCH v2] usb: storage: Ignore UAS for Initio
 INIC-3639 (13fd:3961)
To: Alan Stern <stern@rowland.harvard.edu>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org, 
	usb-storage@lists.one-eyed-alien.net, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> It's not clear why this should be solved with an unususal_devs entry,
> given that the USB-SATA bridge works with some drives and not with
> others.

Fair point, thanks for explaining. Since the problem only shows up with
this particular drive, a quirk on the bridge isn't the right fix. I'll
keep using usb-storage.quirks=13fd:3961:u locally, so please drop the
patch.

If it would help to look into why plain READ(10) commands stall with
this drive under UAS, I can capture a usbmon trace.

Thanks,
Hafidh
