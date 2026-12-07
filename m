Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657688;
	b=m24wA/WVnwmeIg7oQFy095liKLGgv3VOzPg6M1K++eBzzvz1avQ3f+TscJBrXJ6SDu5o
	 xByu6luU8YetFjCVlQqyZTBV5C8N/CAhiErZEqUtf++JO4lPjt6ATSgcyUjdjK6cx/glR
	 uCa56Cn3p6xE74PeFPDFMHyY2Mg3mVhoRmaJI3tmQ+TNTu98Y6pTvTsK89/MRkHRpwSHz
	 q0/tjLGPKVirUkmt6PUl3mHssXrV7MHvxPbWSstp2XOouPV19VwL2lSZtX8MtItR1MRt5
	 wSLfjXxgNPaaY/XEspCEz6OKOXsm3VjISzBgcoZd5xL3rUTWu1vAYxvnM3Cinvl6LCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657688;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=S2X52UT00P3KWW0R2shIfGBnqhL9WZePLQ1pmU7jOiY=;
	b=DAmMZXdX1z/WrDgaNj3KVuaodwOBjQ1EMtDvFS4JVHzbaJ9GIOYYUFNYbXnqHQOIu7Wt
	 tPZg6m3EmqD5oQ6I7szjYgXr58KAu6TvmAWV8ntRvihxhL+9r0hUabrrtaElcCUJCkwX1
	 p4Ayy8cU7R0UWG7csbCPev2SZIQArK3NB1IFfU/76LeruiHONcDYqJ+qrdG69Qgf/Yym1
	 XnnkxN2/owCkMgecs/IcR5VGcpmGrzxoYyn3QkAMcowG5VqLkAcTz/Eu/iSWwGPChgY9w
	 cvkU4Qt1sEcz+loQWPLKxUoXJMV6tR+DTz05t2hEbt5v0B60JHXduNSFFDG2ri1cdCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PogCe6rY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C807606A324;
	Mon,  7 Dec 2026 15:34:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PogCe6rY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABBAF1F00936;
	Mon,  7 Dec 2026 15:34:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796657688;
	bh=S2X52UT00P3KWW0R2shIfGBnqhL9WZePLQ1pmU7jOiY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PogCe6rY2rAmC/Y4bJegJONxjALO7jv+YEIkPEKKvJfecnYlIZoecoBPssllyZmDE
	 wuHBj7dL5C6QYV5Tr/ZNC9g91ybUsJxEpBa5N5mnBjtxFCnHiUJB2h486Hn4JIBsnE
	 0aPTzIOZrTolNm/XXb33nVJUdjbM0TRNCw3zUcxXjIqQ45TZ6ozEydagAXatrrSLfT
	 CCr+ILkc4Ua2eYTkeYiuVu975Rmh7Y2CffTfXgMXbxFqpm4YkqUfylnX3eOl6bu8eO
	 0K9i0VKaYbdhRQQ9Ag8YTsmj4dEnihyNzZOtG4RsAnlZhSa//TNQNwOAll4lA3YoaO
	 NTbEyX9d5Ah2g==
Date: Mon, 7 Dec 2026 09:34:46 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: devicetree@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH] dt-bindings: usb: qcom,pmic-typec: document PM8550B
Message-ID: <179665768469.389923.16555259420592390118.robh@kernel.org>
References: <20261125-topic-sm8x50-pm8550b-tcpm-v1-1-f54040ccbbaa@linaro.org>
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
In-Reply-To: <20261125-topic-sm8x50-pm8550b-tcpm-v1-1-f54040ccbbaa@linaro.org>


On Wed, 25 Nov 2026 12:09:25 +0100, Neil Armstrong wrote:
> Document the PM8550B as compatible with the PM8150B typec PD and PHY
> controllers.
> 
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
> ---
>  Documentation/devicetree/bindings/usb/qcom,pmic-typec.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Applied, thanks!

