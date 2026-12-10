Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912480;
	b=fJWeCIt6F6fCdlRFE+cSC3QOq7DXQznWAgN1hFN1a+F9rJUgH5dIQYgI08vcpnvDwMLX
	 KWV74U3lAIc7U2VTKer8BrgV/ObmHq2ugTYonZwld35Feoa6wbLl1eCNvOPAOxDkzExaz
	 WUBtiGxasGzC5Ich12cPvHzAWs9ffx+Zxsp0cj6s8X5hd5LUPOHPBG36/rWoASWeURW/4
	 78JtAjJkz2s61X74sPOYt5Me9wagcnAIjR/tjVYqtCYyCC4vtA6L/TjF7XbKkZg6J4eC1
	 PZysjga9A9LlDoYu1xyFbfu6kGpTHKTO0gXQrGdLxvusCRQzjZ0EeqI9olAkGIEyZ4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=NICokERb9gzSMGVq7k8tAJ1/zfPc/1eYAgiUPKei98A=;
	b=XQtj8PyW73K/2fRSiuDrkFM1VAO5bibvNP0epx7OpGDNJv2p79yqVvxkYg8Dmwmy1XsN
	 n9t443age+UaoRkLm6G42daM/SLVSmwEvinSZXnlwMxQEqbKhttq4adb1FzMWZcA8H8WQ
	 XQaXDsq6RxFUc4sPIjyhpOy4O4K+xQqUW5wwsuQOk8vonpIxzOw6ZgYOlrtzqA3HFh928
	 7542bwLyJWe335lCwTFip5Oj3E1enN0zyP3Y23xKs0gTH005rWe14dQiiTUZ6xCfNML9m
	 GatkT5lt7jhQrJ8NkNvngMSf+QHIN1VXLqP1g7EgJmVKsP0pjSUGwqkbyNiQMI7Zsyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hEeiUApE;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5CBD606A693
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 14:21:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5CBD606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hEeiUApE
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so619042f8f.0
        for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 06:21:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912478; x=1797517278; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NICokERb9gzSMGVq7k8tAJ1/zfPc/1eYAgiUPKei98A=;
        b=hEeiUApEoUafHMPDVbz6nwsq4lXVKy4tMuoQ7tDW/oenuIQWETqWeTmWoau/LjTt0b
         wd/wq+MEWvViEAgFl4K80mHyKM7fdOLYJO9gWdm05UR7ILePSeA1zh8KpxSHNYymb1Zt
         MoCT+uBCl0lSKXtWpyWhpOyo5HjX1JB4vH3h+AufsGReO9dRIETyU70nb8Vq819s/lcw
         ECTAahFAQjUfKjolsZGLsZDeAohHGkFbESJ9y+/V2uqqo3zjIm4FCKcV0ng6hKISVyS3
         YtvnWHQALtiIftwkuKUnMwVAXolyUp4WaH1Rv8EKoUYGH5tMhCQLR8xuRzlKjjI4WiBh
         Oenw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912478; x=1797517278;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NICokERb9gzSMGVq7k8tAJ1/zfPc/1eYAgiUPKei98A=;
        b=2qnW8L124OcCBhY9ORFh6RUCOKUC1NuK6kfA3A2bjPxtf5xAAJ46Uv6X8LGg3iYkSg
         160DMawrcS/CKCu4sAp2ac5BVk0MLJgEM/pF7OQ9t4RA0okWB9Nj9qFhhBUOJaKzhMiX
         wdc26G42detuqWpifoE7wHxBfa3OtpB+c8QUsVmdguYDXAdH8wxi2PwGlq7QBWGh0IIs
         x0JHM4M7Y4De0GOsafz8Eo/K2hftsjPUAW8vGMFhdc+S/Sgm6LOP87o7ECoGLzKxJf++
         reXO3mc4ZBXj4+c6+OoI26PZqGWYB3ooKzH372Ih3LgAkgR7QqDUu6vvrnBj35tWFKlp
         /gmg==
X-Forwarded-Encrypted: i=1; AL+hErGnVZtZRAP+VbuHdNeUpBUkwfHfb08XwR6oaBthhx1G8ap5X1219i9kMpNc/4DALFTD1v610FI/PAY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8qENeLwsBElpm60qDsFnSCuwVRr/GOlqIIIIbC/R63J1oTCWu0
	mbY7QAVE5OLQVxIY35XXbdRphjzSwKaelK//e921PS6txRIRMFtD8nQ5
X-Gm-Gg: AZFdTZdYdEGcYZWjNOGPlYPxJU1qwltZtmKjSD/9Di04Wvvhe/tP3ddr3beaL6lRWsr
	Bav8aBgAQMgLHm4F4HBYcHCYK3ha7lNSNADkS7bjdJV/31WaDaug0YySViSphd4MXidFR8WiPtr
	vAS5XzeeTg3Y8pKo5Lz2ieyN/lekr9TK59qCUoeYbcv1tH/EXBFPuJWnHmvdEWi/TO9knQJOdpA
	fYTEzE3IxUXptOzqFX46Z8/G2KhdAbmYLBx2TlKbpBv6WjgJUoXr/hQXm/pR/jKjIY7OtLbVAXi
	xFdTvMwvjkpiJ4S50XP5DAvnD9AR+9SvEVYRLkVakUyspjd6OS/qPusfg+Oq3gYto3rzzZ855fc
	GyuC3mJ9fwDpqyy3+WDumFBownIFELpaMqXLKmw5OHt15c+o640rtvneNvA/myryFG2jMoAxMwh
	Zoj3+HI66ftVagV/ayxIuNzO3HZqrX7QL4E0MP6WAtUJCuxMwW6D5cYqgvLtpv40/9+3+uncUEK
	ALqLn2omvU0RolqfleOa0m1BIsrpr8Mu30wiPSIHgXrZBq0Ln6GHHrCRZKeJlj3rH2USkcceGzz
	NOKelk74xkzD6+4pxnpQohqv8kgqSOSWzbXzDYrbjOxKPfnWTMk9wgj0ot0s92HgoAIdRWHaG4f
	vzFtmBxZNQ0FVnQEFUOM8Jw==
X-Received: by 2002:a05:600c:470a:b0:4bb:ab2c:67f7 with SMTP id 5b1f17b1804b1-4bc19d60ae7mr52442275e9.8.1796912478068;
        Thu, 10 Dec 2026 06:21:18 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:17 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:41 +0000
Subject: [PATCH v5 01/10] dt-bindings: interrupt-controller: qcom,pdc:
 Document Halliday PDC
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-halliday-dts-v5-1-43cdd5b695dd@gmail.com>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
In-Reply-To: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-crypto@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=910;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=Kip4egCvC2ShmIl9JGdEFwxfnwreF5bGvxZlW1rZN2w=;
 b=4Tfk9/RSFflOoqE8RTVKApbIG8ClOnFJW+ojwBmm+AQazZn/WVUEeTNDIxtifGTFn+DD2UqNr
 QAVT9hioRWRC7VlC0IzbOCnh3LJkVJfn6TZX33oYsJ7QLortWMBlcs/
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the Power Domain Controller on the Qualcomm Halliday SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml b/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
index 8401d3b48e0f..cf20041e86c8 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
@@ -28,6 +28,7 @@ properties:
       - enum:
           - qcom,eliza-pdc
           - qcom,glymur-pdc
+          - qcom,halliday-pdc
           - qcom,hawi-pdc
           - qcom,kaanapali-pdc
           - qcom,kuno-pdc

-- 
2.56.1

