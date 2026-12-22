Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983251;
	b=2noZzGxU80h3F09tra9OB7BK9ey2FR0OpiK81CTqtFaCMIXLuY9nPrdaGXHG+JCJiI1q
	 IhQePFXWx3MEC1zJfyEQg2uF5mMg3OGtk5rlJrapysQ6y2MKqZPOSSUNgTqL2I46HvFaW
	 rn8omsySOcU755P7HPAoxEHD285jxj5Gn9Eo7XCgNMhYx7VnOKGtU27DJBYj1UrQZm3IO
	 1h3KvvVOAn/SANvQdj84sLVgtW4OgVxYnW+sfPTKcFlKnNRsu04MbpB5+RuJRxKfX64T4
	 xKAXfnUIcglkEFjPMiLPNQm+1yrNrIzxDR1esHiq0acfoNyphUl2iL+EzbRIpX2vF8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=h04dwl49W/raH+whBFjHNc5IZhu2Y56RcDelo++7lfI=;
	b=yBPtUbpB1fZk8fTNbMN28FctVzAIY0AbeyXsyYjg8+HytZCcHZJ6aZYSWJ8HxLjtcV6r
	 8w8djEZVX9mL0zojUNZ3YAKqA6N0aaJth6naExUU0hZ4IGx+he+dHnV7eFBgnN9C+g8wi
	 nlVy0uYpF3C6Y3UKoTm+xvw2M/L4FtZbkbSARQizUUqtYs+NSa0+oNVJOe+AeOsP/w0QQ
	 eyp2VNNsgf4B1xsxVnDCcXah+CXJq9hwk1+is3AUM1jnwQ/hv6OsFUu4BKsD85FHtBPB1
	 THpZAO3cyLbv0ATYkBA05run+o9UoCwfXBtpSFPghK/qccDSK7NuFE03/G5jLOU4iLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZKl9Xu9i;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1433D606A334
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 23:47:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1433D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZKl9Xu9i
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb8ecdcbb8so852925e9.2
        for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 15:47:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797983249; x=1798588049; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h04dwl49W/raH+whBFjHNc5IZhu2Y56RcDelo++7lfI=;
        b=ZKl9Xu9i0/HRCoAf3McJCowek0D7us4BYn0DI0kHUbEtnvur+RfdaClnA3KQX3FvsD
         8aCFUDnWEPntfV5M3le7zVbj/TgZb2QYIgbvBfb7uhbdk1Nvq48wdpuX3IXyJSihKUiS
         V5/SUj2o4SAN7iakH788575c1m1osIVq8wJ0MqHvkH9kVEgxyHurS/25nDJGpi3R/0j2
         r2Fdyke9033NfQeyuHEQTzYq/BloNtsFkQnoyiJSTAn9Wsj5oElpnl+0caWYhh5v2v/I
         bENRrdhzk1qlN6DPdXMWR8tjJOnb51y7W5oBIgb1SJFllgK5jeFoWOqlui4SwTGEuWAB
         jwFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797983249; x=1798588049;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h04dwl49W/raH+whBFjHNc5IZhu2Y56RcDelo++7lfI=;
        b=SV3qxR3VAoP2mUI7CLI+BfnnDrcDAr5ypn8EWABR50o7rL1sk8gS3tEDh+/AHi9X06
         9eofpgGGfALTRNBZdtVPZxwCErOmi/HYETaUGqVQLtR/UDjC1Z07cqhOqi8tdoDZqiKl
         QGCKZ3wqS8f0WacnMFTLFRPuy/1ypmlf2E0RufuuBmziCBMsSWkE1/g+vO5WEgEvKwCn
         vx9gwkmnd/4GOHqFQ1rFUAS3YuIdeAJcEHVHye7Dbrdlp56gMYuqTXvlHJJ7i0jJJrTV
         HTmpj5Hf5JzmoomCLgmgaQr8OEH++kCblCc1B6/jK5gm9EWZJZxyR24qWSSRtcoC7Y0Q
         M44w==
X-Forwarded-Encrypted: i=1; AL+hErGyBZd3brnNja5fZ9JgBA1zB/GcCQSZXlDajh9sbQo55OUpvcCKqsVBddJJqe3IlF1NmFeiP7pIbr0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH91tdlGfd72SFrgn2fTMnMTi0q1P1UPW8radUskvemAGdPezY5
	yQHHy+F9PzwdPZ9XKrPyI0fwie5wcjtfvJpjjt7XsO/zkfFVrFwWWRNw
X-Gm-Gg: AZFdTZedWVpCpn+VBo9zYD6b2N3Zff3c8e/ttimZgKkVP9Z5h8xRAsLI9cRPA84kIBp
	62Js+SBfOR68gRWhdZsDSzX2h/kXQPrN1O/BLIwRol6+GydWNfUxBbbaEv8lrfD6dnM9sDEvIAf
	Lhk7RvQAc16uSR++Ft6egc1Gio0HA45odfxqV4pKd7oOQHrT2nb8hLfyYyB1Q9HXbxWvL9urS4y
	KzsPWzZCBmxl+A4+3o6SUgNmvdoIyvSWGCf/znvYN3clRZJtPT8qGeYU/tGgr/rhIIoek7q/143
	O6s7HwtK0Ahtbc/xPKLlqdVbslxZFZyvibATvFKllyiigzSqemybg/G0KHlXQFo/8Cl9Mnr5oC1
	X0dZmekpjVXWNMiF7NR0McKHyzPAZIou/k2O1x3nhkwvlEw/EU1rmAWdRn1mgcYY2NXRtGDlaWD
	VLd4ZMGk1A5493j0qA24jl6N1SQZVdY2E/lwjMzdNNDcAWjp4UNHukKyjiRFtEk5Oy01DZX4yto
	Ii3cZEnh/eGxF13nDV8usBV4qU9NYYRkV7vpSF2hOMxymE6HHOWoB+MXwUqqU+MycOISzZa7Cfw
	3kL1QwnU1yBNjJc6W/MpxH1z+qRZtNAxQQSd8fOkRZ+0bRHh8VlLr/f9RwCCDNQdbfD4wL2hNhI
	I9eUW9YHBdMzflKoyaLTpBucV5lVtlzlKKNQ=
X-Received: by 2002:a05:600c:215a:b0:4bc:a43:762 with SMTP id 5b1f17b1804b1-4bdcf8934bfmr45476535e9.1.1797983249311;
        Tue, 22 Dec 2026 15:47:29 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm327424765e9.6.2026.12.22.15.47.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 15:47:28 -0800 (PST)
Message-ID: <ccbd5541-f262-4da5-8ff5-0907f39978f9@gmail.com>
Date: Wed, 23 Dec 2026 01:47:24 +0200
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
Subject: Re: [PATCH v4 20/21] arm64: dts: qcom: Add initial Camano dtsi
To: Aditya Choudhury <mail@inferno0230.in>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>,
 Jassi Brar <jassisinghbrar@gmail.com>, Srinivas Kandagatla
 <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>,
 Thara Gopinath <thara.gopinath@gmail.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>, Robert Marko <robimarko@gmail.com>,
 Guru Das Srinagesh <linux@gurudas.dev>,
 Viresh Kumar <viresh.kumar@linaro.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Wesley Cheng <quic_wcheng@quicinc.com>, Frank Li <Frank.Li@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>, Krzysztof Kozlowski
 <krzk@kernel.org>, Georgi Djakov <djakov@kernel.org>,
 Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
 linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
 linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
 linux-mmc@vger.kernel.org, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261222-sm7550-soc-id-v1-v4-0-69333fbc3230@inferno0230.in>
 <20261222-sm7550-soc-id-v1-v4-20-69333fbc3230@inferno0230.in>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <20261222-sm7550-soc-id-v1-v4-20-69333fbc3230@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Retested on a Motorola Edge 50 Pro (SM7550) with this series and the
clk v3 series on next-20261221, using a board file for this phone that
is not posted yet.

Boots to the root filesystem on UFS (HS gear 3, 2 lanes), USB2 gadget
at high speed, cpufreq, 28 thermal zones, ADSP and CDSP start at boot,
modem and WPSS start and stop, suspend to RAM with RTC wake. No
deferred probes. Not tested: display, GPU, audio, camera, Wi-Fi, modem
data, UFS inline crypto.

Tested-by: Andrei-Lucian Bogza <«redacted:secret-source»lucianbogza@gmail.com> # Motorola Edge 50 Pro

My earlier tag was meant for the dtsi and the driver patches. I did not
test the OnePlus Nord CE 4 board file (21/21)
