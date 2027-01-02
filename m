Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798883616;
	b=qvX+ezpAR7q2sUl5baxLHQYgBODUJd3h5D+dnENbOV3EpnUSql3vwVEZyqjpizANrTlm
	 EHAenBRaFkCskGQpQmANCPN0wq9nuZJXUN+ok15drIbJl2vOCP5nnrfdkbOWi93UfQyT+
	 42KOVx57HWJ4tRtSkEOcc6mayFBf1fpERxDnNzvTpvjajGe7yEFgMvLRfEfyK6VS6qFdD
	 Mfr0RT6tk5bi/19l+2X5ATkL0XQ2utzfXd5Uil6k5LLY6/D9UUhl3x5D7MFdiL+HgF735
	 ugLQwndKgpruvcQSpPOgx2qiNi03rfh7xc2o/dbY37S1kYJB4edqQA3UOOmSZKshzIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798883616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=lHtz1yabXGM7Lzl/zHVRgy+RR1L9MwPElbNlB3tEV3U=;
	b=ixBHR18lFPNOE8o5QrijKWH1j8zaCRWqEwNQhU+VuzfYHS62azu28gje0NHwzQmZgAv0
	 QcbC/FzF5fs4zJojVIOAEWf4Xe9wJIifTR6mTOUUosjxH/jMJCweCJT320JiIxkewpBtX
	 hX8xxOtnHu+WgoaQSvNbGcQcZgibb2wwv7oihi9PEOFZI1HaNHoWrOVUMDiz+bf7RI5Gl
	 Xd4qQecLfxMmkI6uxetTrqua+HYGObWGEPJFlJQcDls4b8OfoFe91f2UdVOYCzFLh25+m
	 cTHKVN+PUgX7jPbZYPkt4a1dg2FHLfGVmQoN+hyuohreJKmr2vtL3k60jvLZrKv7jHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q6byz2YJ;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B46CB606A684
	for <linux-usb@vger.kernel.org>; Sat,  2 Jan 2027 09:53:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B46CB606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q6byz2YJ
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so47081435e9.1
        for <linux-usb@vger.kernel.org>; Sat, 02 Jan 2027 01:53:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798883614; x=1799488414; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lHtz1yabXGM7Lzl/zHVRgy+RR1L9MwPElbNlB3tEV3U=;
        b=q6byz2YJ1BGnDifQU7magA8Ttz0hwADXB/PokyCjhw5tMsh5AxkkJ+7qkeEQ6g6Otd
         44Tzkg/0GriduTYlXWFIVbey0el5e7xHtBmFMMvsVqFUYj/RF26EhdbkGlkNKKv9Te5f
         FELJYmKx1PvGgxFSOcdW/nv57hOZKd63r7xJgD+d6QlgKv8enQxXTqVwemK40Yx7xWel
         L6XJKiyYFjaT89a5zyAPEtJT5g6RLzv5RAvLA6zZShhTZTCXN1o0ROdvqTmwP/1Kjx7l
         Y9B5MBIzrEGkooe2Ynow1ZhbVPkRIetaouNY9TekTF+WTyMZbRtKQvOaj9LCx1ldpHqU
         UGQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798883614; x=1799488414;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lHtz1yabXGM7Lzl/zHVRgy+RR1L9MwPElbNlB3tEV3U=;
        b=py1pCh/C0uI3XcbrngTocVbS7AZx4V3z9PwvdKYc9LZgDNeWmhph8IduiijbpO3EKD
         jBc6oxphgFs15RTx7eOgOinFjbpmLtGkEyM/tj6Kjg/ZQLk42inuhmunU2rmiUqIQiLU
         moRL6tg8+movwgFb5xwadyOUrkZyR4roZjYKQfdDxUoQ2Q34AgU7wiYZuEyU3r7MWA+o
         b6fu/BKi0Yp67Y836htW6wtP2ughNzY8Ks9wrFlOA6dUQM3VQiLb5ytDwqq9stzJlS25
         Ns+uz5K1TWnQoE6bzCalUwk8PI9o8oABOL2SdRmneDh626OA+wr+7TduPTSLNEFrmg0b
         hO3w==
X-Forwarded-Encrypted: i=1; AL+hErGQgXuceDezOecF6LTYfU1y7J/72YQ+/m9hNkZ/g7/Xv6FNa7Yhk9T3pbOp2wDaNCT+RW7BuhFKl6k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHy5YFa+ho7URNmZCuxRsjvZ9bUAOHzf6VX1ewChyCXxvHrx3sr
	o/0LTrblZyOr3HJiRdUKxEQXm5UnHEdyVQfABmGx1FJOinHSHUh0tZv1
X-Gm-Gg: AZFdTZfdmDKIPuWsl8bASffO/rz7HQQjjL/1W2EJv2OjVt4IWvAV1E5Woka1BZlduzR
	/16b9lOrkSXKsOamKDKM0gf569LAXfbsocO38qItKEXWPGAVyp1g9uQDckkH2V0NE+3AsSX6ZUa
	oUXRmxOUn1f/r+s/VcSFZp8RODaydJCCYQhlSJpkc4lw5mEGAFYIwkFch+dGeYB4uhs0eQZH/4l
	EsV9BrqqNOHbtvs8G/N/R/TU6RBgHlhKYamU067lMdGgEDVE8HsWKb0HScu1ZiWkImiV4f1+nwN
	ek12gEHNm/M3k2vGp9jXg2N4qicaFe9L+ES1rqwH2dZ1iYE+jQKW9Btn9c21VyCHvg9uD98Zf8U
	EyDSNPbHbaOv9SBJji5u+xIsvw3aCL6coTSvXIJQJ7DDCSXkXvHfRjA71D+EqKZv8asvuQQTqrf
	CEcudiHdlCzJSt17dsSHCCTjR+jryDuTbcqhge7qK5y7e9LVCvSieMoSZCaV0qjv6c6/cLGX3A8
	DrVA5RmwY0gWh4GPR6GWDVJCJERPXoOUDwN4GmULiY2SO51Fb71L2VyBQb/vgB4yQ/UbtYa+K5K
	GSbXt3RGk07mE9g5ZrZTHl0Evt1uQy2cK8qmG0Y+BWZkDNPffa3uF/n4V0HDQYcymUPVVRGD5AF
	1RbRcdg==
X-Received: by 2002:a05:600c:34d3:b0:4bd:96c1:5643 with SMTP id 5b1f17b1804b1-4bdcf8b9583mr510822865e9.29.1798883614134;
        Sat, 02 Jan 2027 01:53:34 -0800 (PST)
Received: from [192.168.0.2] ([197.250.82.197])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm84163133f8f.58.2027.01.02.01.53.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 01:53:32 -0800 (PST)
From: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Date: Sat, 02 Jan 2027 12:51:30 +0300
Subject: [PATCH v3 4/6] dt-bindings: usb: dwc2: Add ZTE zx297520v3 usb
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
Content-Transfer-Encoding: 8bit
Message-Id: <20270102-zx29usb-v3-4-2faf7ef5fd8f@gmail.com>
References: <20270102-zx29usb-v3-0-2faf7ef5fd8f@gmail.com>
In-Reply-To: <20270102-zx29usb-v3-0-2faf7ef5fd8f@gmail.com>
To: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>, 
 Navid Ghahremani <ghahramani.navid@gmail.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-usb@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=955;
 i=stefandoesinger@gmail.com; h=from:subject:message-id;
 bh=ptM41UVbKo881XxUHfD+HDMny3+TyrzzHp7I+G6xmeU=;
 b=owEBiQJ2/ZANAwAIAT0TvMhUTxoiAcsmYgBrOMi1Xkut5c+HKUogSq4GOLRi06dystG/zGffC
 6BcrC+2aOuJAk8EAAEIADkWIQRDFvS2qgVbJ5UyXWw9E7zIVE8aIgUCazjItRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQPRO8yFRPGiJHJBAAgiAus3YqaHI6rDldMj68etjiBnOA1M7
 N9Jby7xiugVJSfcaheKYJuaseKVe1YRkN8fHccOcVethcbyGi4bWdkxSAbxKRYEKxmwA440cL0z
 f197gDgL74V8iLMgtME92LCszDR2zClbrZjyLmgXSu7wxdbEk+pYuUj72NmVoepzyJ26TLZeb7N
 sd57HGJXGnEaY6wCgTxl0hzH47B+d2FXjJTeYP7r/E6Y9da/fgoJEj6VNuUb5GZJyFqn3hqQxKT
 +XZz0nFbS/YImkBfoF5xVSnNk28583NYZz1jUcTQiq2qyNU84lFxwNEWyzKPwBXERx8Fh2dX+xz
 bCX9/KDKCAZ3+xgRx8BEZTrrYJPTPYIKNTpaw4v4NSNPz8cue+Gyy9mix/kJrX3VFuaHV+Nk+/0
 zC/xGCCuORBFArZB6vpKcHMJ02STa4Xl8oZQY9DaXYrl2Z/WSJfHuwrkOjexlkpszoeQf/L/1uv
 PPF1prNjoflGYtn6KsFy/ml0ml2dXA1OmffMsb29Vx4uTCz3QNPZ/mnPWbVkqg0F4GGMYv0QkjD
 xjxfLPhq81o5w5/gcN7huBiPtupXgDntYM8UqLVII3lmTtTUwI2nqcTYbuvVm95SeYmeFzNRPKc
 pqBBmRvi5ociEG/myHw4IMk71SsBCFYUgGMhhu/Cn6d2iGl5/yn4=
X-Developer-Key: i=stefandoesinger@gmail.com; a=openpgp;
 fpr=4F9C2C8728019633893EBBB98CB81F9A72BBA155

The zx297520v3 SoC uses a DWC2 USB controller. No particular quirks are
known at this point, so the fallback will match to the dwc2 driver. This
specific .compatible is added in line with the writing-bindings
guidelines for possible future quirks.

Signed-off-by: Stefan Dösinger <stefandoesinger@gmail.com>
---
 Documentation/devicetree/bindings/usb/dwc2.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/dwc2.yaml b/Documentation/devicetree/bindings/usb/dwc2.yaml
index 3b4763f476ea..74ca53bdcf4b 100644
--- a/Documentation/devicetree/bindings/usb/dwc2.yaml
+++ b/Documentation/devicetree/bindings/usb/dwc2.yaml
@@ -70,6 +70,9 @@ properties:
           - const: snps,dwc2
       - const: samsung,s3c6400-hsotg
       - const: intel,socfpga-agilex-hsotg
+      - items:
+          - const: zte,zx297520v3-usb
+          - const: snps,dwc2
 
   reg:
     maxItems: 1

-- 
2.56.1

