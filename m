Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798034451;
	b=wpFZhkQja9fzur1944otYF7c2TfLvxJIT97UxjBeLrIVjYsLl2aY4R/xwcHt0J9tMkxD
	 TTtEcfV2upZVUaxdxCwv1l5dBSqVp/OAcxXBlZi6WglFK5OF/cytHndlcqhwWJN3Q4+/k
	 AEifwsLkb+RoyCyG8k+Pd68QSSbk6kwaCEmhJsn6mpvhBmXQomOvQGHh6mMBXq031y9Rw
	 FMRAw+hL8EENzNQjEpVbNxAOoS+WdH07qFJniMhkO25r30r28rX2gwYlHEsnMA3768n6K
	 5oT0IzcC76rq/uxmyDD0sSt+N28llp7m0JGlF04eMmN1pzLYkYZ8dXojYRu4YeU5KRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+/59ldjI9t+7DUeS10d1WOsq3pUO0pMaXcXeCMnfznM=;
	b=sHanmfx+31mHEwJ38EoT9Wy7etVtUX2R7lw0CCSOVXUEY2l/EpS9J8YAH6zTJujuZJ6h
	 Im1a1STBA0DGCst8RubL2iNzlDpE8zN0NyguoFWTNT8hk7COU7+qrJt3qWe5j21NIUriX
	 u6flVnIjwdpqBBkQ4zxHHw2XsYvRC8kB5mVaYw1lciAo4ltNXEoGn6WswHEF3+3LbpSEK
	 wQmysNrXLxlj8mHDuboJe4g/5kwbJ6r7+WxG8L/jhXqIUUh6RzPYhy0S3I8QZz25XUhPC
	 97L2qFf6sYQ2nrb7O/kP+zyJmb3vtdIhOFLZsn0KOTa6VyqhuGyd11wRa3W9NBPPX3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=laPJ2j1p;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DB87606A31A
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 14:00:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DB87606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=laPJ2j1p
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c56b64846dbso353427566b.1
        for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 06:00:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1798034449; x=1798639249; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+/59ldjI9t+7DUeS10d1WOsq3pUO0pMaXcXeCMnfznM=;
        b=laPJ2j1pIyyZLJ3G1OJJ+jeC7WAsWFrdTG4EbLa3w764GkcCF6nqyu9dLeGyReJLVY
         fB0HTQ60fLTpVQc/90kasGPw7znnrZrXY4nRZPSpgNWBUtuKhtWP60c0XNfJ99e8Tt30
         vIAKOVjbLGdx/ZSxlPZ4cuZlJcKABR/B/fxYc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798034449; x=1798639249;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+/59ldjI9t+7DUeS10d1WOsq3pUO0pMaXcXeCMnfznM=;
        b=Blwr/arwRBJiG2mZ9INs7GI3ZZKsx/ol9J+V87uicEYqCmhKT3kszIlaDdddW5t7IN
         q1tOIfdkSMPU9Uqx/vEt493SbB/B1r9vpCyHKkDqIhEdWqSkkeDHMDknTBFjPM7cee2c
         I7tdbhOFE7Pl7PtgI9gUPJwfglG0QD5BrZWqpvJEXaNO0p5zIfWisvZbGdZaQ4FKSFz2
         JWLLTPtMgmor0T9UAI/m9VsLbQi3w5GPHBYDr7q/rLek7rAnxcs147Z5zomPfgA6LAZE
         rkN56kXHNhTEKmSeq4yHkLc8xq97bYl3P9fjEssxnPHxIfwtXkunLoq7uixAFV+iot/A
         wdZg==
X-Forwarded-Encrypted: i=1; AL+hErHSPRK1OSOLirYBKWjF7/mvTxtgD3ktgDGJVadNf7P4gRRpkivmvWQ403z2UYktwlpPmSFTVchbkxQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFa8/LGyYMPz10FNME0+Sw+FtuuU6THDstwLG9w5tgoH+JeLVSJ
	GES4dJEVxyO9pOHIDyyJ6Z6sbGi8SrhDmVbP/wcTdDTR+pnLPjCt49znyYYOmeivnw==
X-Gm-Gg: AZFdTZeRRyreeSVsS/nDeWd7VIb/ETqLsLevNZx238+LbbzGKi/QKdw65Oz+elXOxmC
	XLVAPgyQYpBLQEbY/O6s4Oc+YJ7fA9fj1RF3ZV9WDNgXbBCHgWkfqKwZgjDRqnEX2VmIg/OMgYe
	fRapAsBziylFK6BwolOKXydhtD/F0ci7yLa83MWdd4UKvXXJeY7fHpKAfejDTOYYT74bnW1USta
	bw/1/JfRhQFJ44hHYug11au7AUDE/PGDKPpxuYCLopTBZ0cR9bBB/FCFPLirNlocAbBPit6kePi
	RebJmt1WT6m/mx+syteni3Kt9ikBMDzsm0TZBmvRkLjpOnyvviHJIVF32sYXH3NC4lwJ+5z3j8M
	yPOeZtXMJAB7JJ8diO0UxCTk1x85/wO16HSex1ptlZo67wpFPOn+pvPZeOJWIgDbRxbH77+o0LR
	pRSdoyxm17FyzrqlJrrwARBwJDEWuvRak8Qy7OW/ztLPkNcIYu5xalZdbv7UrAACViBm7W0tcD8
	LyAK85fL2zWh2Uf2SdqXxE5VAMdKL7oTCbKFDMG7HAcXI8ECkaa7O6PCvHZDeDwv3RaMKMyIvFg
	r9Ag1Vdlvso8azspxusUUQtPHOZMVJuGXdSqtxkCVsOHtyedGnpoJdekOETRgjmJLqMaA/laHPN
	z8gx+7AnnWCmamGhPhQ==
X-Received: by 2002:a17:907:6c17:b0:c55:7331:add1 with SMTP id a640c23a62f3a-c59e139e0f0mr491734166b.28.1798034448831;
        Wed, 23 Dec 2026 06:00:48 -0800 (PST)
Received: from localhost (66.122.147.34.bc.googleusercontent.com. [34.147.122.66])
        by smtp.gmail.com with UTF8SMTPSA id a640c23a62f3a-c599a5cb4bcsm331284966b.25.2026.12.23.06.00.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 06:00:48 -0800 (PST)
From: Andrei Kuchynski <akuchynski@chromium.org>
To: Vladyslav Tymoshchuk <tvlad744@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	Zhendong Liu <yzddmr6@gmail.com>,
	Jameson Thies <jthies@google.com>,
	Ivan Ezequiel Rodriguez <ivanrwcm25@gmail.com>,
	Andrei Kuchynski <akuchynski@chromium.org>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/7] usb: typec: ucsi: Clear the connector state on unregister
Date: Wed, 23 Dec 2026 14:00:47 +0000
Message-ID: <20261223140047.1414687-1-akuchynski@chromium.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261211161608.1773-2-tvlad744@gmail.com>
References: <20261211161608.1773-2-tvlad744@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, Dec 11, 2026 at 06:16:02PM +0200, Vladyslav Tymoshchuk wrote:
> Glue drivers such as ucsi_ccg, ucsi_stm32g0 and ucsi_glink register the
> same UCSI instance again after unregistering it. ucsi_unregister() leaves
> ucsi->connector pointing to freed memory, ucsi->ntfy set and
> EVENT_PENDING possibly set, which leads to use-after-free, double-free
> on a failed re-init, or dropped connector change events.
>
> Clear all three on unregister, and serialize ucsi_connector_change() with
> updates to ucsi->ntfy and ucsi->connector using a spinlock so a
> concurrent notification cannot schedule work on freed connectors.

Hi Vladyslav,

We need to protect ucsi->connector only, not ucsi->ntfy. Since only
ucsi->connector can lead to use-after-free. I would:
1. Keep the ucsi_connector_change() changes as you propose.

2. ucsi_init():
	for (...)
		ucsi_register_port();
	ucsi->ntfy = ntfy;
	scoped_guard()
		ucsi->connector = connector;

3. ucsi_unregister():
	scoped_guard()
		ucsi->connector = NULL;
	ucsi->ntfy = 0;
	for (...)
		ucsi_unregister_port(&connector[i]);
	kfree(connector);

4. Add at the very beginning of ucsi_unregister_port(), before
mutex_lock(&con->lock):
	disable_work_sync(&con->work);
This will cancel/wait for any work scheduled earlier.

Thanks,
Andrei
