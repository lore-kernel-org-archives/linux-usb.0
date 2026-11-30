Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046411;
	b=JX/Hmhn8pUj/Sc8vY2trR02c2YUNVvmoyQFy5WuRNvN+c79QzBi9gc6xtiPAsiV3F0iM
	 414o/aBpsLULGNH3/NRjDnuL7QloTrgdkup+WInTiVNIo2MqKFYS6ZpdccI7yXv96AsIn
	 16+WGlqLNIbRjUah8kDtCx7/bZirBQibc6Ea4uK5mOoamQGwgnnVH65tIUDMR/txU5x5+
	 +yuG5uuNN89CSKp5yQI73lQC5ftKSUqW4DPgUfrNwIi3Nn9VCoHTg1ORzSPd0GLQdWcMU
	 PDjurNI1KUqF3G+H3wNEcHK8JMJlyv/wXI9PDbFK9WXF0ypFZTt4Xwm1fRYKw6heH8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=0gMkbbLOot3bX7ZvRSJsql+Zsoh4W/ttXNIHMpReErE=;
	b=VQFgAa5gLbvaL9baJWfg/RX7sJgsFQ1aQUSoc7bFDKjoTkEWuUUv0hvwa2CH2pqxoFSW
	 n6tfOYp/T6pBLnVUIqTwaM6PpRjIURZyjMxcUEQck6E5BHtmEmUp9DmBX73B9IOTiRRSr
	 Dtzw6kkBTBPZLAxeiedNDtxVyeAOafZ9I37nWw93xP6rQWmdGK2cETgxtemJREsci0B49
	 kBoAWoqE+YK9GiUr0QlnnxKTAjYXiIokvRnsqmN//3ijhhzfXcFIWJtwcpJvUC+RpecLp
	 OLSJZuCHfEkM2I59KjYmMEdaWlpEUwu0zRgb0Eh2w93EJumQQkF9BQSS8tV0oR0ZmSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YQfBVZVu;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D83E606A33B
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 13:46:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D83E606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YQfBVZVu
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a42b34e930so9299547f8f.2
        for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 05:46:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046410; x=1796651210; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0gMkbbLOot3bX7ZvRSJsql+Zsoh4W/ttXNIHMpReErE=;
        b=YQfBVZVueFSnsWJBDh8U8ta+qPnR3UvmUEfK5SgyWC1f37jwIncDEaSmnWhy/ZRuJC
         PFJLeigXJGHZEJWjXe6EAhg7+TMFSBxSMVqfuCO3JjGQK4ojc7q4uvkgZFtOZQpNjXqc
         COLnfQM4KOGFN7iz0uSNGnmzRDNRMDW/DIb5hhHgOFhO2aw1NY5QKYjBRhddXsYaJsjK
         CsF0VN5jDvOrJh8rqWlgPZVolPWQxZAcNN930SNDFq83YHQ4GYb1/neW6qxOzKz8td/Q
         IRb0mb3iqOUvUbudnBgaSfD6VyJtuvLECz1rz5806oi7vthewqUsxPgQ0aFrO9cq8kbZ
         ajyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046410; x=1796651210;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0gMkbbLOot3bX7ZvRSJsql+Zsoh4W/ttXNIHMpReErE=;
        b=yWOIMmeONlslbQxJJ5inUlb0KT0D8c51HbszIlOb6cJGygg46/hqOKnIVw9cli4X7P
         vG2QWvatg58xZlEZtSiWoc7zbMREo1hAKTHQNHiDY7CInTiBkns5pRSFhIkF1DcWEA0/
         SgTamcaptRPbW9U5fqDbRlMyQtL+Fpt3kb8eIZNBaFwab1NjtQGxAqPMuirwEjL0piJw
         Gqybd39Xz4YG1xHk4C80da4Qc4ztgrych0jg5ls6ddJgbvm++LPrV6n5uKd59zPITKMu
         33AOiHKXpke1nMRXhX9fYE5i28DcFPm1pCIJGZjekUN+Su3DtheBdsblf8V0OpXE1Suf
         tevA==
X-Forwarded-Encrypted: i=1; AL+hErG+1PeiyusPIR5FxHyqisHvYpzPeTNvxXWeODu3NNnxaNZNK0vuXdS8M4W38Sz1x45bihJNZTrS1wo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9UloE1eZW6g98UCIfoo4Uo08abFlgOjNIePR73UR20JLdNvqFi
	rGXjY/GH33xZ7Mq4RrIEcw7iJbyBJ27KZgARACbURd4wPdXO9/EqDllzSLDa8Az1uks=
X-Gm-Gg: AZFdTZcK5h0mENEEt4Jc9+Eq2LUUzSFWrP+l8Yz1f4Ld/0awprRoaR8arQ6hEbO5MTY
	4Bu6FwfsKVEsTpEeSRHOo4QlWRSMZ+wuIiSv1lTOgnx9PIHfYosm1Pgupyl3TuqTQpq7NO5rxk3
	Xcu3kPiEWGAJSy915lqZb3ZyfkHCX0G7zbjWvOC1ItiTo9q/yqospmMIJs93TUT+esTjcEaIjpH
	73wPZtEjAxPR/h+cQt86yFtUolY1s0KKpMr3MQ+mUjXNiMyMx1CB/bHGEbtBkyeE0KRkxo92Sx4
	GQC7/I12apzBpTtleRVYdLb3QSJV6oXXZcBvC3TfIw1SNHNhFnaXS+c8nRDOR+QEGPjdwxiPUSM
	2tvcVbBC5BQoBblzd/9ZJjf+st/ruhh2A9Vkv2LapBNX4rtJnbOg+MmPH8GrsU0wpU95qPcr22I
	4lblTocqdZFdZN/JrlTEOSiU/J78zNYigSKWRWgJqfiy1iyjYV/WETyxICuVFpM3CFw3EdmAYXW
	5EEruid2TIahYmfSyNEDyrcC6DEzTVQ4PM4cPLdPAYiWvq6kYGDhUJ/+ueL3jD8+9d5g+TfvPyn
	JHpHld/65eMKz4ta7qsJ3bTOHuanexvRIZwVWQ==
X-Received: by 2002:a5d:5f85:0:b0:4a7:1613:7206 with SMTP id ffacd0b85a97d-4abb57f7b6fmr66872525f8f.47.1796046409766;
        Mon, 30 Nov 2026 05:46:49 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:49 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:20 +0000
Subject: [PATCH v4 06/12] dt-bindings: crypto: qcom,inline-crypto-engine:
 Add Halliday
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
Message-Id: <20261130-halliday-dts-v4-6-8bd36ef89b74@gmail.com>
References: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
In-Reply-To: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
 Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Georgi Djakov <djakov@kernel.org>, 
 Sibi Sankar <sibi.sankar@oss.qualcomm.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-scsi@vger.kernel.org, 
 linux-crypto@vger.kernel.org, linux-pm@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=991;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=iODhhsd3yfvGtcciUvxgx8qkDXgsEtkBlczLh6ZRfrQ=;
 b=cT/P1iaEthC7UfC1kDW2iao8XKyMiFiO+fMhoZxscQCJIUi9pBWNMrNy2C1vNXDxFN1gkibev
 zzgwH9PSurcAKE1LME8v+eW/I8BXNCTcA0uCaRpbADv8a/OTj+tLlVA
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the Inline Crypto Engine on the Qualcomm Halliday SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml b/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
index 23bf98c2b9fa..1512fd1d7471 100644
--- a/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
+++ b/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
@@ -14,6 +14,7 @@ properties:
     items:
       - enum:
           - qcom,eliza-inline-crypto-engine
+          - qcom,halliday-inline-crypto-engine
           - qcom,hawi-inline-crypto-engine
           - qcom,kaanapali-inline-crypto-engine
           - qcom,maili-inline-crypto-engine

-- 
2.55.0

