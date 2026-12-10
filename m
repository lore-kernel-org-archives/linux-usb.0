Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913904;
	b=e3O5G4f8eBQA9c85vlkbJndRRZLY3f3PPMMtD9B8cJoG85GnWmc7IfUeawQna26zeiWO
	 3xcrEAVuEckDIjFORJgOeUyUOSepB04YvJOf5kfDD0Jb7DrM/PIHvqnBWhf+SH6cDj0G8
	 6Us27+ZuVSsA5c4Qn7CW7gZK9n7QKi5d4awEEA33A34CXBzRyW+4q6V50aEEf9yzx8fwp
	 ZbfS525hqIUX8wcWd7BPKo9q1lyVqTGZf9S3nWGVktru/uHA4UlGF15THcl6le57f4bhY
	 MV+u8qiEueHI0E5uoTnU1IpNt6HLG4cmsgasYeHIIqj56r33hYPgqyNnDsu2M/Va/gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ngJbzwJjuc3utwKAjsamT3UQWpYoZM/ANxOgFgERggY=;
	b=uaLT9vviPXaTmREeQ9MrgJRVSOxf9t5qqOz3VeI5vvwL+HFvKTFyVmwi45vQOeYNeAaK
	 CvNWV82j91SD2hbrJUuCht1ncuPhVSPTqeHpy3nvqwoVuUa9NUFchp6A+A/rY0qspFv/l
	 ka7xERTUoI8bnkl9ONShbeThX+CJadJEQAJOSbdO6LRJEiU5gABkRaABv6C2g1hoZymtF
	 se+K7Ff1OEwXmjpyxkNB60kUl7X/2xmjwIVBfWJq/UCMS4LnMMhKHvmCbC6EJItF66vb4
	 hobydulgk1dJKnP3Rfy7yE4IwIaQ3mZkcDM0c1FW4m5JQHSy1QiBONJOsC6vi5LvzJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PfEU4kEL;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1FA9606A32F
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 14:45:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1FA9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PfEU4kEL
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-48e47347279so1373544f8f.1
        for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 06:45:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796913902; x=1797518702; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ngJbzwJjuc3utwKAjsamT3UQWpYoZM/ANxOgFgERggY=;
        b=PfEU4kEL6tbjPXhn1NRQpW5pktbtJMOhTeN+gijsOKWKln+rdf9EgLL9W8PAnAnwtc
         /W69H3R9pzZWIelogJs2HbBa07azyXQqqjhBa1SogUQEUZps0xFH1wR3frvDzlgksa/z
         TVp+D0bMi1dZDBi41Yi6HzC9sbkkChWeUHmLaBrSER3gySdW1ax/Ke6LYLnZbYrTKswq
         emTfTyHUVLE5HB4ux/0e683/dYYKjbu0DuLp5niQltNpd7iq22PMb+53ghfUrJksmRq+
         OW80czMQMWeQVT/miCsIS1tfRy68SOAlN9tjgsU8QrxVFkJQjX8ubsv2KAwrin0xJhup
         +rhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913902; x=1797518702;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ngJbzwJjuc3utwKAjsamT3UQWpYoZM/ANxOgFgERggY=;
        b=NmNX0YQnIGLIM1eJFSU0FcyF3khONxP0U8BZfC7foBUywoJnawTrC2Ad0Jdm1PqDF1
         YuQHaMKi0Pap4F5epLvFufIzXhCZfsDdyKUoR4betij1krTKhHKGzGmFkLaGX9iq9OU6
         zIvDI+3TP1HFkVNYXyTuAC+IgtszycHA/aY9fTWfft1RwMzUeyrWXdXLhKdyL91I4tlV
         BXMIj6ctd81x3oGxobzcrPpPeya2LvB3i6OkjgrEqZ03A5r6V1mlMvFSWsneWTLqmiU8
         PbUlxwjRWjlNT4szUB4f8skmv5BuktG1t8Okpf6AOTtYoux9VWcOPOl0dEZ5FtLmVQZ6
         wOpQ==
X-Forwarded-Encrypted: i=1; AL+hErHe3EDqEQEHLqpVd0VWipWOzsurCixvzu1royAkIILGAxvau768V7U3jcuZt3oglpkHxB5xs1iq6rA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGaNb0iW+Ru6Ai/fn89clUEmwd3zqLhuXnemCQUiQ0WoJYd0yLG
	5+7vs+tEoWJZz34bQktmDa75DOeMBmDrhFPNr/B11zpdTYPODTok+XZ1
X-Gm-Gg: AZFdTZfoinCrpTd/TlMdniK6ld/3cJuWyrhMqhWBAHZbXByaYhlBGiPDPWKANsP0LOL
	XFASPkAJpwtobz9NV+TRz2z6k+nzegYDJVR1mY52q4n++Zz+mZmdvkQhd7BsLhhdpasRplU/V1B
	WuLY3jJAJgUJbl2S40+M+VKRTe1a/M4AvoUJSr7M0p5P9lYlNGksQNDV1aRKn77RKTS8fU4/I8s
	nTBE/P68nIjx7mP/TuAURjQ11saKmAmOUzejfjplj6VsKVgczz7rP46cijbhdfrHFaTOsk2v9Y4
	LPuXQzzmE0FVCHl06h7VCfawMc5LDEbtwRn10OniiQZH6dfTcBzIgugkb8GIjqInn4CjSKaCHqc
	QOnOuVDTUXbmmGlGGL3GDIi5sgGO5M8gEjJRFSuyLlPxz2naj6hNMVNzo7SAHTkUmjX2mEQ6KWe
	h3qjMBhu018wX37xDXN/1HBv0vIYhXr/XY4iurXRA2LEJwyrgjJuNDBiwLBbEOhOCpV//KoFNtD
	3d5PEqZjvxvGoTy58VkeqYki7ZV50ygvKqEvdISygfGNKrtOG+q3Xd+r7Jp5kzbF8CoAzAyH5c8
	uQq8DYm9Cud2EUTtdxjbV0HC/4AZSMY0oTgFloSw7Xb0/+A0w259geWkannLAgaM
X-Received: by 2002:a05:6000:238a:b0:4a7:a52f:a2be with SMTP id ffacd0b85a97d-4e046db9c8fmr12638774f8f.13.1796913902252;
        Thu, 10 Dec 2026 06:45:02 -0800 (PST)
Received: from flare5 ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5a66sm14148046f8f.10.2026.12.10.06.44.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:45:01 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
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
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-crypto@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	olteanv@gmail.com
Subject: Re: [PATCH v5 09/10] arm64: dts: qcom: Add initial Halliday dtsi
Date: Thu, 10 Dec 2026 14:44:37 +0000
Message-ID: <20261210144437.3847304-1-lightofmysoul@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-261318@kernel.org>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com> <20261210-halliday-dts-v5-9-43cdd5b695dd@gmail.com> <sashiko-outbox-261318@kernel.org>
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

On Thu, Dec 10, 2026 at 02:37:58PM +0000, sashiko-bot@kernel.org wrote:
> - [Low] arm64: dts: qcom: halliday: undocumented qcom,halliday-tsens
>   compatible

The binding is already applied and in thermal/linux-next:
https://git.kernel.org/thermal/c/07e4cb69582e

Stanislav
