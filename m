Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035054;
	b=yMdgZC2VnQIu5P2+RU//a/DfqgtcQvy83+sF/UOGdJtqoKvJmWVBf71dPOPy+NOIKUNr
	 hrmeYaWFSxQbbaUqOb4MW/USpozS/xtI9fLPXeGNjDKEi/h7KVaUnpU0v0Ukd9Mdtv06z
	 hI2ojn1q5MnDeHysY4bX3PSmrFy4jsG7IUg/IeMy2LgD8ksrkWnsEh07VBb/bQfVGbOVj
	 +RsKBYLemxLPYh1CE1SJCOMO/IA/GrqaTWIEhNpDvN/R6eO5fBMmsshOOjVB4EWKnVM5f
	 X5IlXdzL6gDYfZzkpbQv6mCwKo50cKUPicDUi4ayuDc+Qybl/pRRhMuXlNqHGycG6Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D5D1coIlC64l+aJCeGZhH9ZX60z04knaykfEuvaUpYE=;
	b=AK8q1ISTDnOJ+7+PnsjiOeBCXkXXot09xOrQZlXisgB5QZnPLUGMOPMUhpN3zWZKX6gP
	 O5eMUYxrwT5AyE7eNgfrAZTrN3bI7X2R7S7DFJKac3jeUzNYvvdbLJlLCzMgT2kmmUkjq
	 lEHrVIvsu80ohSEw+9/ro/luAee33v9z3kd/kAFnxkhg3ujM81EJgJQiUkj/7YRt4a7Z5
	 hCL+Hb55iQTPXgTCJ0uBvRpid7f6mlthTtvMtcYjFt4Cm+yteGVzJEXKQfkhCrqTWF6Uu
	 rcvsc2bdkCmjg8o5ZTrJ1KgOt0vgaKWkvhVWJSPJ7XmXHiZ1z/BMUDBYJZ7FJq+Kpcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BYI+omzH;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E4E0606A692
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 10:37:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E4E0606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BYI+omzH
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso94639055e9.0
        for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 02:37:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796035052; x=1796639852; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D5D1coIlC64l+aJCeGZhH9ZX60z04knaykfEuvaUpYE=;
        b=BYI+omzHkVFM/G5Z64YbRQFULtQJ3Mcwr13+yvEctRTDcKHZNnh+FYP2jhnw3ATwXT
         BiDYHImI/DCrx8EM5T5fSw9anqoP8s7HFa8OhzRuA/IM60VhQe5LBa7jSREPTnnmQbKS
         MpTTs3Edqfh6tpQtQEjtH6ux8IEvf9NtSCv/4p+03zzpUo2scb6w6OY9sSqD855kvvK4
         6oRtsIYA9QR+bbF3oDXdqhyyFvhv2LSL8+t1OK7xHpk/WLF2X9h9nR10MNwRKo3qhg6X
         lUK5zy9asGEH4zXqdCPsSZ7c8sel0Y48GICv17O5Z9Q0RjaP2BLHyfGGflFcwdgpZ3W+
         QnRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035052; x=1796639852;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D5D1coIlC64l+aJCeGZhH9ZX60z04knaykfEuvaUpYE=;
        b=a1TXQDBweUfEbk6jB7nSJ+uchKhcNiknkvrT1LKqqb2LKllq4gH6qvCP190/hlEpTp
         OI2AHcXyzNoTcDvI2PwR39VmlU6aX0pYe/OIf+8iywgtbgof7VxmUekVzFpzgWjgkWrq
         mGo9W0FOkqeEXgLqLygCnW7lcP/5Jgg4w95ND9fBdphEtCHN/soa0S1fOtzVlWTQgyi3
         Gcv6o4GrsvPLqNi1qvoGGoo1oMKu13uRdPGwWZHTMqzfkKnHwD27fhAoqn/l9FPFJbFH
         R/wsK+LJip8s+FbXLVmzBnsOITCImfJj9kDt/fWx5oPoAjV4SPs12nwanfwHk8PCDL8B
         D5xA==
X-Forwarded-Encrypted: i=1; AL+hErEu1EvhTY5WrehudmNzua+3pDJIapRVIIKhVvR5d0kzyT5mhZD11d/aGJ1vJa78lpmcc2ojhZD41a4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zQ0iK7nBCTw/jbdV1PDCrTldYIbGjP8+yLr9zpgWG2YIwTGwV
	NjyYGFOik46pEkafcbZPKL1v9htTSJ1MR3NvGO9T8mwOsGAbxWXBOEnN
X-Gm-Gg: AZFdTZeKWx5FmTbvDBPVml61Hqh62I7Ue5O5X/F4B3DUrSuljUNzZZ1lY9HDf0HTAZP
	1lr9Aeb4v0Ip8sJclPCb8EA/ALKIdHUOhkDg+LsJgVBV6KDMfG5PSal1qqTaJ3COOZL/NbokEgd
	popbi6CP2rgrKksi2RRoGmpZFWz0Q9826JkOG4FluKKugjFmhHGjUJ1qS7sk5heoofakP0FPATh
	pJ+aQct2Pdd/UVEiNmrwFeoxukvawGTqLNIQ3ZqNWZKbTBoFNS5//Pc6Tr9Ocb99j4GdTQ62g8m
	ilGP9o3ScKFAGM9BOHe6a4NIInzuzGIN2MhVpOu1jjlgHBVsroXFn0jQkil3io6kQGPEe8eenlr
	QUnyC12HkPx6ojVsssUtBczyrCIq0sSW2Z81eigSuODrL6W00FTtPOol3QLQIiUOZtlu0JgfbQj
	SIgxrNrjUTslP5qZ7cRBGDwdIFVDPXyQ6dChNE8iMBjAOySrNPv7ldyAaMkFGcHt0tbyxeofWk5
	9Bd+l+k7wcfBlyzYXbEFzhMzBoigZTWGDrdh/d5zg95lMmUT8RFN6d+C1pA1nbny3NQnRVx3pwl
	6i21GXGPb3oZUMaeTvI0Fzgz4SA=
X-Received: by 2002:a05:600c:4f10:b0:4bb:60bd:5398 with SMTP id 5b1f17b1804b1-4bb88804d35mr750895615e9.10.1796035051785;
        Mon, 30 Nov 2026 02:37:31 -0800 (PST)
Received: from flare5 ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906817ccsm578500775e9.5.2026.11.30.02.37.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:37:31 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Robert Marko <robimarko@gmail.com>,
	Guru Das Srinagesh <linux@gurudas.dev>,
	Thomas Gleixner <tglx@kernel.org>,
	Radu Rendec <radu@rendec.net>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Bean Huo <beanhuo@micron.com>,
	Stanley Jhu <stanleyjhu@google.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Amit Kucheria <amitk@kernel.org>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Georgi Djakov <djakov@kernel.org>,
	Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
	Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	iommu@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-scsi@vger.kernel.org,
	linux-crypto@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: Re: [PATCH v3 14/14] arm64: dts: qcom: Add Samsung Galaxy XR
Date: Mon, 30 Nov 2026 10:37:15 +0000
Message-ID: <20261130103715.791471-1-lightofmysoul@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <9189f45d-571d-410b-b562-beb7ff07c9ba@oss.qualcomm.com>
References: <20261125-halliday-dts-v3-0-5c8311c0b70b@gmail.com> <20261125-halliday-dts-v3-14-5c8311c0b70b@gmail.com> <87280d80-9047-405b-8dcc-11276d34d2dd@oss.qualcomm.com> <20261127231445.3623202-1-lightofmysoul@gmail.com> <9189f45d-571d-410b-b562-beb7ff07c9ba@oss.qualcomm.com>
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

On Mon, Nov 30, 2026 at 09:40:08AM +0100, Konrad Dybcio wrote:
> Do we know if all of these revisions shipped in production?

1. The vendor firmware has r00-r22 and r25 devicetree overlays.
   The bootloader selects the highest one that is not above
   the board id.
2. My headset was bought very early. Its board id is 24, so r22 is
   selected.
3. The r25 overlay was added in a firmware update (I610UEU2AZCI),
   about half a year after the headset release.

So, I assume that only two versions of the headset were sold: the
initial one with the Sony panels (rev22 overlay) and rev25 with the
Samsung panels. I do not have a rev25 headset to confirm it.

Best regards,
Stanislav
