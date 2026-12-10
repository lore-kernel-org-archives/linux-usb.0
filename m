Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914080;
	b=ZIb1lO2F8TYqhLDRDSOQe9+09UjmoKq0KZfQMLlmoBIOSAzGlAlwjM8wkA7vxgv+Lk5W
	 CQyAburzVm7wA+5ww83889QR7c1KoUeKfmhxr13Anii6f8kgAbLQPpVH33WinksJHfpQ9
	 FAaXT6wXs3xMOUOCbJKl7FbioIXgizfMCbIvSPdJM2fPXlLmBsjAY6tuZMjycy5hHK4ap
	 RWxP+hrBlDZjL1fo/86JehJTW2mfB9VHmPH0Uoz7oLozwf3t7XN4bxh9BDIjyV82D6h7W
	 SkdrQD/P4oYgEMh3EVK/4jFMo6OmDEZ3nymJ7/v1VVsQ4QO1Y0Vf/NVfu1VPknQ/qBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aLvEzEloJW2QKCtcBhRLCEQwE+2vtNOs+XHi7nEUQ+4=;
	b=A0y9VGnqLQ+yxJJWYG12HHRMZ9+lTn8D65aFVVKYB2xVCAjSZwjHXB/PjNjl4kBwVGbK
	 ZgRq5iF0WYtxEDjgdpImIMuis6sMOxMt6rip0l0m10t83iHQE2dtPqNY4rv4tDjtiVnsH
	 PCNsizIMKHme1DVHlqUf4kw1/YBlKAqKIaEM/g2KJbW2QalZ0zbdnzNhG8JJ4He4qQ5pT
	 LT/Z08sEL/zVv1LWpfOq+yelN35fW/FDtlAYs6e4VuYmRNd4BTl/JgzhdSYTzDyQo6om8
	 Ogh9TgkJrAgiC+8ukSyEqtQYfFNZ6H1qhB1lJYzG+dn/NpwG3tBnzJle93iEWMWRuCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aUVeC+sP;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E24ED606A335
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 14:47:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E24ED606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aUVeC+sP
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so17199375e9.2
        for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 06:47:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914078; x=1797518878; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aLvEzEloJW2QKCtcBhRLCEQwE+2vtNOs+XHi7nEUQ+4=;
        b=aUVeC+sPh0zTBytCsXRG8cmIrQW70ahTOz2oYvotJVoi84P0jjL6XyQY44SNJv5mze
         AWwI7WLZ/HEmvD8hrPzYsWGkkzFAWvgd2+58wC18aslFMZozPBtTYLXjQuMWzc+llug6
         LJuA4aApfnx09rgGVYHdmwyeiyDT9j5OlB9jK2W/phQS4es33JwfxDJbcB7G7xgVDKGY
         CZpRP9LVYYvgUBTrQfyUifOhbX10T2CJiR5Izym/8mYcPn2BEVoFZNqODvr6c+QVmO37
         wQnTGUW0ZqcItw6IGbQ7twgZF6X1nPTyhw/vW8VHZOFfi4cGzsLuSMtZff1U3BPpvXbv
         aZ7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914078; x=1797518878;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aLvEzEloJW2QKCtcBhRLCEQwE+2vtNOs+XHi7nEUQ+4=;
        b=w1LLfeDQYlUb53lI+gSVddicYXBQLtFR5wB5QejXDrHiEarO9yfv1mnR6F1F2dW7TR
         Vq3ktLyaQCb0O5KznxxJU3aAi6ivPlDrYFpKdFcc2efPgGC/iAGMr2GV2dRoS+v+ruEc
         jU5S3+MAw1U5Voz4tPK6agzatrSvApCEv8rUPQDC6rWW0/LV/idYsIvvXMeHbcm0aFCR
         WgyuRWmc136CIa0Pdr9imB6SZxv3Syi7Z+B6F9biS028Q+UcSJfNjM4MOn+XE+CBZx9J
         lPw3IWrtxG9hcV0Ulfo5LKYJfvkbSkRvOyhHb6XyjByjY5H5NFOH8T03T93xwlvHQA2y
         XSqA==
X-Forwarded-Encrypted: i=1; AL+hErEIm+5lqEsXrN13LhZmeZGjPEvrOEgSF3mOgEAqnFynq82i1h6kw+dEqLHCQRLKfN2SqtpP+1zKrxs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8rN9gN/FkSmzrle5lT7BIymgMxlAOzH7XQsIYT4ujJDjADEFvb
	/dQ6ydn5U2II64EN4Ifh7gA+mwmT4eg/35dbfrVu/XSfLNkNxoO3Ehl0
X-Gm-Gg: AZFdTZcaHJtVfeZy2Kne3RPgeh01DxS81dAZxYLHgehGu2EFzE84cpLtWjBTwwvj6Xb
	AmOY+a8hCqM87M2bvHzlVjXKDwfSBiq1buSHO9kUpPGLbtLRLt2SID7yQk4yuwz5wkATENFMDsd
	8aUfpeoKJeDbLGR/uzUr323F6TniEP8+LtVftmUg3qgVEcJBPT7fCRgCP5gglLDAhW3Qsn5tLvB
	lRMo4e5RGBxNfawitw2Q4seX1Qafn3J004n+0N6d9+LBHESLEoHGxkcHO7DtCOwFy9zjsSOeJyl
	9ylpRbptF0pcqSI1S2oF3MaeRPnYB4SlTz/jWyTN1dzXIu/bTLxsG22VzPJFGnSv6d7C3mCkCMe
	DyptjBySSvbPCmCmBRYIDCaDH5uFwcH+LCy6GhSQJcRG39iYfCwuPGPGH6i/g7gfH3tO9Uj6M3h
	JnFnsljmgdRgqVuaalL9Hl5/8x3Zr94vbXrkAWY0+CHC8KTirRsa0wGPbX4ZlzjlshDsVvkWNWR
	YnRlW9HfVGPmTliY/r3Vp7FSLesrg/yiRONCsSH01l8MwqIfb7Www3ZOz9O9JBpNTyaruirzE3z
	TbHaPtOMCwZH3uGYhM8IuK2Q8k0Mc+ndsP+NpCZ2jgxP2gWc9I632u5EAMS12Lc=
X-Received: by 2002:a05:600c:c108:b0:4bc:2434:ccba with SMTP id 5b1f17b1804b1-4bc2434d488mr14909235e9.5.1796914078321;
        Thu, 10 Dec 2026 06:47:58 -0800 (PST)
Received: from flare5 ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a02585dsm66405405e9.11.2026.12.10.06.47.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:47:57 -0800 (PST)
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
Subject: Re: [PATCH v5 10/10] arm64: dts: qcom: Add Samsung Galaxy XR
Date: Thu, 10 Dec 2026 14:47:07 +0000
Message-ID: <20261210144707.3847891-1-lightofmysoul@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-261308@kernel.org>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com> <20261210-halliday-dts-v5-10-43cdd5b695dd@gmail.com> <sashiko-outbox-261308@kernel.org>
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

On Thu, Dec 10, 2026 at 02:34:58PM +0000, sashiko-bot@kernel.org wrote:
> - [Low] arm64: dts: qcom: invalid chassis-type value headset for
>   dt-schema 2024.4

"headset" is in dt-schema main, it was added after the v2026.09 release:
https://github.com/devicetree-org/dt-schema/commit/bcb597bbb0c988b490fdd6ed08d023d6ddc538b9

Stanislav
