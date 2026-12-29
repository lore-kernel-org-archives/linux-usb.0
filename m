Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798547409;
	b=MITMh/KmFrIyW5isXlY0ErkVlbcIfOU60DohTO8F9e1kdv/YCdh5YVhFN6bk25TjTx5k
	 rVVV+/6AOCWRAPgBqownpf+sWfBY7FtxM9I4UClwhvN8TotNuMJSQkq1cxXGFGRBQEWRj
	 iwM+QbnOWuzfcMRiN1vrwARiYafuUZn5viXNkmUn9mzbFGf2lmLTL6U9g8dWAkSx641dp
	 23NVz4RJaNBgzuRc/m3wEmmSgFnO2Nuzygo1HkSD+IoE6EdJ/kuO7xf7DLQtlvuSUN0MH
	 B5lxHelpex7AEUtZYfcTep4d4HjO3jUd8+msEVc8kbhwQARAGub1O2udwywBcDBxqLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798547409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=CzTMxfaMT6J6KtaV0ZTiqQcNVpl0JiKpUSo4UYQEaAk=;
	b=zn9w8IJ0cAT2zA6QlEi6bJD8rityKdOsaGrQVW6zMAhrZl7oKr6Wrp9BsePDZFZPs0iy
	 wMyi5PuJOz05PqIK/K/E1NoY+uRPlswHlmyOVpg+ZR55Y8/rEMnqWDbrP2ZTx9+B+fg+C
	 UWiej/C06mqDDg7AfHWNUYQ5asXnLAJv3NQfJMDKaDnoVTyjg5OdH+Pr2W6QigOgbSNzT
	 OohuTJedBAxIfSPX+QTU8b0kgp1BvDc8JVDM7Im7ScQaZIrntFvXr7FCXlneacfnnEhDn
	 C3r2K5WYl27JfYTADRAA0r9ScdirumiGySObIypv3E+AS5eMPf+FHUDCA6M6MlV+8iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="f/7K2Y/t";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1620A606A68F
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 12:30:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1620A606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=f/7K2Y/t
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4efb90d8790so3965462f8f.0
        for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 04:30:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798547407; x=1799152207; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CzTMxfaMT6J6KtaV0ZTiqQcNVpl0JiKpUSo4UYQEaAk=;
        b=f/7K2Y/tdJ/TLhJydDkfRY75RQ2RBOXx0maXnvAj9HaWRr+nNTdAMUBXLpQVZnMc7y
         Xs/tn1pK7eXD0PdS5BvpKeEjPgxLJCOOD++E+6gaOiHZJrvXsg2vyCoHoX5JypCfNScM
         JBfkakFgoLCz6oCAf6vLpkExwJ2BiiY4Ihu5MI4UieS6GrpkLJm+iWkpLkFbNXfWWXkk
         UatjG4/zz5daeuHZR562/rff1gjXz6rENHrPHk56TUgpvGO8e0xAMafUXuFfSH73uuXY
         WrDF6wnPcxUvs12S7WrAxXdATeehk2WtDjOABGxHXINDR0xDLc379M7VC688cpKrbwX8
         dDKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798547407; x=1799152207;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CzTMxfaMT6J6KtaV0ZTiqQcNVpl0JiKpUSo4UYQEaAk=;
        b=UvqiejCnAtROecrM/ZOm/uKcGGzTerGOSFXTQoKmt+ptPI4Chl8bIZrC7AvyQIvhDD
         VL1/Kh6KGtKACsQeypM+ExtF34mrb2hBEA2TwJtC+9d4jrigrzqwLL4q6HrZx64rLKNd
         pzIdgv1YoIB9dnseJ+BzFILPv2r5pXi7DI1dH6XCsQDo80xBdmr2Bat7yduWOLPUZNT/
         6jdCfVZEJl4DMSgev1E/RtbJQMmvoYU6ngryP4jzcCpk9GWxJSG/ALrEV9hdo/LfE7kG
         BHaZzpeJioyan+b5JQMkOXOiMGA/Br3ZjGlA+qDd59Whp6iUhosj9R8j5PZmkuNJ/8uS
         VxtQ==
X-Forwarded-Encrypted: i=1; AL+hErHpLjmGMGgf3fLYq0mliBjWEurhOVD7R94oOCLj+BelR4oa3Gdpp1tfs9z05f44R0g7J/o76iZUaCw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsYJRUR1e0e1ATPi2DBpU7jmsKdj0TnQ3dnsOhsNvTGf/5YsWg
	9v/XD5eKd23QFHUTMwP6tLaBLbYFmX3BeEc7ZbzgrS43RYyBD9FRJKzw3EJ0Q0l03Wo=
X-Gm-Gg: AZFdTZeH2tITgMY6Hx4beuJNfYyI0PqRZKlDELrayKgV9/92KFuQ8JFdL1PyAWq0tF+
	PKJqlKAycc5slzf20a3APyzK6c712imQelr5WKBnohnlbX7VnlmT3hCSHHL/hFLsXm4fnT6lK60
	CzNeixYatA9czHAEAL2uMub+lF9SpNks6ABgOIzQDJ/dq5insLsB6UjVaEd6ECitp8dXKKf6sP2
	ROaOcJQrSf1jFH3LPXE/GPb2SkHFuyPvAojig4bwZFEuedOnM+i9UpUi64XT0LtCpW83+7lObvt
	W5dWVOruwd+IQYs87otvC8dLbBw9qGF5zIFKfby8CJTqSV8eTD5Ugcy/UgrrqeDOFJKrGuRMmbP
	d1diTNK254y1tYQvYSjHTcUCg76diO286lKyDODBQ8jntHZ5tZWie0kh5tdmccGHI6YDKuJEjLs
	tcU74ItHoSEr71kFQb49ArCPDXPf+IW8z2ng5CLY6lVKq0I+UPprw8uC9j01EaKW+xr2N+sTIkJ
	Ib/KMbmS4xSstaU4uiJ08Dtwg6sTJ2un2dv5AZGTSmMGTk8vI8P+Hu/bdI+D8paN+HxFAh51iYm
	ZCOtq3WfD7LSi90Y/Kgx+84zo/WetI4xzy5ZdFglr/5yetaLZRar5a/r+oht645f
X-Received: by 2002:a05:6000:29c8:b0:4f1:6ffa:1d0e with SMTP id ffacd0b85a97d-4f16ffa1d58mr3409478f8f.8.1798547407333;
        Tue, 29 Dec 2026 04:30:07 -0800 (PST)
Received: from [192.168.0.167] ([109.77.140.252])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm65270232f8f.19.2026.12.29.04.30.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 04:30:06 -0800 (PST)
Message-ID: <761d3e32-6bf2-4bd1-ab18-25d1eb9ee585@linaro.org>
Date: Tue, 29 Dec 2026 12:30:05 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] dt-bindings: usb: qcom,pmic-typec: document
 wakeup-source property
To: Rakesh Kota <rakesh.kota@oss.qualcomm.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org,
 devicetree@vger.kernel.org, Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
 Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261229-add_wakeup_support_pmic_typec-v2-0-12278a46ea38@oss.qualcomm.com>
 <20261229-add_wakeup_support_pmic_typec-v2-1-12278a46ea38@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261229-add_wakeup_support_pmic_typec-v2-1-12278a46ea38@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 29/12/2026 10:15, Rakesh Kota wrote:
> Add the wakeup-source boolean property so the Type-C port can be
> marked as a wakeup source, allowing VBUS and cable attach/detach
> events to wake the system from suspend.
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
> ---
>   Documentation/devicetree/bindings/usb/qcom,pmic-typec.yaml | 5 +++++
>   1 file changed, 5 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/usb/qcom,pmic-typec.yaml b/Documentation/devicetree/bindings/usb/qcom,pmic-typec.yaml
> index 84ab93e70d99..1b16e32555f9 100644
> --- a/Documentation/devicetree/bindings/usb/qcom,pmic-typec.yaml
> +++ b/Documentation/devicetree/bindings/usb/qcom,pmic-typec.yaml
> @@ -86,6 +86,11 @@ properties:
>     vdd-pdphy-supply:
>       description: VDD regulator supply to the PDPHY.
>   
> +  wakeup-source:
> +    description:
> +      Type-C port can wake-up the system from suspend on VBUS or cable
> +      attach/detach events.
> +
>   required:
>     - compatible
>     - reg
> 
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
