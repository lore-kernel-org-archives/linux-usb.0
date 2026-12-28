Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798500780;
	b=KNkAJ4Lvq8XXy95l1aGq5KYvEM/WsnhpVa9/1P4+iZFEPw1jZ9ZpX6cS4xMfGF1fymSP
	 sPo1XMaaxPGBpZ/XXJuDhP6oUqTFmyXH3KMwvFeMIrofUANQXrU/p44iloiUYq9rcpqY4
	 OgJ2EQYt/TvPnH1RtwY6SSqj50LX9IySt1+wqVf16fae0lw2oQxdtJhQAhNya/Bf+GDPy
	 O5PczUCM1K5aHxtUjRE/nZfXtssswc3TcjPENOHaFGteunr2/72XFh8PsbppTMxwEtu46
	 LkTt0fhs8nKtEYtA8mQvqoaQDJvmj5k4V5N6JgitTVEK+NkOBWVp1LLvx7Mf6Q8dL7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798500780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ya0IK0aKOWxjU+oc+hBhnTn3RGLrJe83qKqVVrM08Io=;
	b=Kt5MZlbGuIxVuuZle8RKrQvU2+jioIFtnwJ9IE5XfHLejIN9D7HW/dkDh1xfivse+WNk
	 o8x6G/5ivfHqTXRV63p7jDdYa6nkhI4XAbECWdYV+3rxsevg1Fl3cRztSYMGah7xOwjnx
	 2g5NEuacQqReVmI50CHlRF4TEtSfgh6jzqTXwBs8pNn8NesPhhXJt7XmWrowWHNr4SYES
	 e2Tuem0qw0tX3VRB8b03Q8SIc0Abrn21S/CyOFJdclz9E/7RYFapAKYcvQt1bl4VCm7kf
	 l/cIsqpa7x24ZWk8Zo3iS0pJAj1CFG1iphMugIjzHxxOHb+llFD/KesQ0AUsWYafy/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eFP9VMbc;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEE92606A330
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 23:32:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEE92606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eFP9VMbc
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso40750175e9.0
        for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 15:32:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798500778; x=1799105578; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ya0IK0aKOWxjU+oc+hBhnTn3RGLrJe83qKqVVrM08Io=;
        b=eFP9VMbcKEtYBM0gHUkKtoYNYpB8wBtYPeQJt2+VRUFQnR8A7KN63WP4P4V4+WpAiC
         u87jloEcRfN9E5pgU2oU3XNG6OkJmHJydcZ7mWl6ABx2VaOPlbMxPa6BEOIslVJ2jcX3
         WUt+rDX9nAosy3kCAx0IRveRCUZNExXIqsMunLSRXfZ91T0Sh2xZBHROZdjMwQ5cBxpY
         mk+xEypL/Q1vOLYKTxM49bm6u/mpar95YC67l0AHPPT4/CfVpQmEhYX/+cnecalfbwwu
         59Fc91MbtEzE8pLQWQv5oi6sLnVgH+nVmOMXH/AU9AEwuf7SX6OHndQU/QkGMBW34qER
         sT4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798500778; x=1799105578;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ya0IK0aKOWxjU+oc+hBhnTn3RGLrJe83qKqVVrM08Io=;
        b=mpZDdixDhsu33utTHsxYgv2fPvKblaJGrPbqjMAdGIUY+QKegKHZoDJ2NGNmfvTtFi
         pbqDZtt6R3gsTQvodMIVFr8t7FLQ2ZsSRODeRFOrhlDjG40lddPnI8vhPXKNdy7iBHbw
         WIeMGjhy2oqq1WfjrDBJUbPwkUkXrQ97p4AzLwqxb1mZ+9dEHBKJW1pwwB03XDja435k
         qQ+uHkJhCgnEIvMg/phHbq9IGp6Ko8wRgFkl+qeUSh9dKz5hgQXJsMvYjLd1TvNT4FCl
         2vnIPHbqY3RJHR4NuECUO474uko+uM3I5NLN15DUiID/mxxoFhEracZXt4GatC/8C5Dt
         jMfQ==
X-Forwarded-Encrypted: i=1; AL+hErE8oS03BFOsT7wnZHTJFbLg4qevFr4j6guEdf0S1oC8XYIzgpWqH6eCDWSYfO6b5jFbnxf2QWdy/4U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFS5/F/XGkyqde5R3V2uZLlexj6uwpt8XiVQMSZWeCfKN2fF8Te
	BVdgBUxsaeOKclhmGZu94CjIbGCty+0lem8T8X9VEeoVFoFSKjHaDpb7TMQBIjJa2Z4=
X-Gm-Gg: AZFdTZevLKw11x7ToCP2gVxRH8oXsVtF/yFiWkQ9EEyfCXW5CXV8SCzV60ccBsACEjL
	wwMMJhwAvxN+tc5Fy4693bO1OmHTjzzzZuwl9a2FKsVOMHRK6vAXrXXmuDBBD9hMrvumjZ8DlFl
	TS2YQk18PBnsaOfeo2BprAgs2Ok4CuBDHBaKM85uMZlh8lM6U5j05hwVHS0dD2vYvXSqeAWTGpT
	p4yLYyrL61hsos/2vWGI+ZsBvyOjeN5VEgWgTiop4sB8fxEChAJEbnA9OIL3FBgHsbZOLE3vlAo
	6dXCJvxHYue4qMPKFPb3Hx0WXw04tfxyg//5w7UffH5Ge5IVpDyJa35ygrGReQ6L12rOe5ELuj/
	EZ7ShGoLzJ8rzTEFZ87mdlwvbBeDkzErQmRwyo+vz7UEmwUieLfCJriD2Q6dnvZzSRoGonK1ZMN
	2pj/9i4ISgmvxgnQrFdZmzIJ9O5AfgCAw6OlLHFqVmp59/rUWnwrDEZzuO2S+tC5144RdYYT9N3
	igUH7DdXM1XP2oYTm6gJO0S+gkuUWVgq3/2fbdOfvHMkc6bnZYsYH1ABz5Ifyeq0Oqj7VRAcV+b
	iHInqQwRQY/KCKRPcwvZnTSfm63+wiNUtWE69LkYiHeqBb+nQ8Aj7CB1+ovBNhk=
X-Received: by 2002:a05:600c:4e41:b0:4bd:8bd5:f38a with SMTP id 5b1f17b1804b1-4bdcf892644mr317016025e9.10.1798500778245;
        Mon, 28 Dec 2026 15:32:58 -0800 (PST)
Received: from [192.168.0.167] ([64.43.135.153])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm621776315e9.12.2026.12.28.15.32.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 15:32:57 -0800 (PST)
Message-ID: <e25f1d8f-5179-48db-8c45-78225f4d8a31@linaro.org>
Date: Mon, 28 Dec 2026 23:32:55 +0000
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
Subject: Re: [PATCH 2/3] usb: typec: qcom-pmic-typec: support waking system
 from USB events
To: Rakesh Kota <rakesh.kota@oss.qualcomm.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org,
 devicetree@vger.kernel.org, Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
 Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
References: <20261228-add_wakeup_support_pmic_typec-v1-0-620b971aa401@oss.qualcomm.com>
 <20261228-add_wakeup_support_pmic_typec-v1-2-620b971aa401@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261228-add_wakeup_support_pmic_typec-v1-2-620b971aa401@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 28/12/2026 09:59, Rakesh Kota wrote:
> The Type-C port IRQs (VBUS change, CC state change, attach/detach,
> etc.) are requested without ever being marked as wakeup sources, so
> connecting or disconnecting a USB cable cannot wake the system from
> s2idle suspend.
> 
> Add support for marking the Type-C port as a wakeup source based on
> the new "wakeup-source" DT property, so VBUS and cable attach/detach
> events can wake the system from suspend.
> 
> Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
> ---
Acked-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
