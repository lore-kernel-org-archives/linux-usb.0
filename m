Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=219.87.157.213
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366761;
	b=ghzllpMcaRyiaX0Mj7uSJg/RqoSduYx3RBpXkOskMRsVIX/arXC/aFMi0xHem1XlYTjr
	 foFzbxSOa548qUG7ZB05pDYnEWWCCJgOLTKaQ7Aay7P89MKW0JkerkH7I/74QQmdHHjOv
	 QEsDj0BHIbJ4DkbNVJQiCc4k90EKNxoBaSZqYjvBbpp8xBoKHEo8UKO4/amrgX+HRtMNw
	 K8d68nnt3UM10h8cHdeZ+VX+fDvYF7iAl4Bx5Pnw/E3voIJjE3/Os+btVZkXUEPIgWJOC
	 seGNoWw4k+0xs6D6WUnQWL6A87/QXHTH4Oquxri6bac1uF5bz35gKz+t2CBppCFQmhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366761;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-MAIL;
	bh=+KaJpqTxzm6t2zDyAgnkNk9jhKJ4w7JAim6fKj5WF1I=;
	b=I0cLRnYJgiaxSCZWSRYDCYfBbJ8bfkK+X1B6T41brd7X4hjCaB2mosadQcclAhOPrIsd
	 oQPhF0NmC+6aU7sHexdfmeWYPk4byfbFa4xETUboDImMvaGFyXgO7oRDRbdj9VHFc65k7
	 2euaeA2ws8wCCvMP+hGu0Om77vxkPs1FbjSuQiqFkiypmA4c5rb1C5J7HMeZ31XOuD8xc
	 DRiofSftoLYYL07ja813xxTx8cmVBcle9GhHlvFUq0YjOXS+RAxGSj56/i41W5HiBb73Y
	 yAC49uSEljHrybcqgDYn1kKB61J9frWE6C65LFFuL/ybccQ/3kLUNzG3evHnjkxdLHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ite.com.tw;
	spf=pass smtp.mailfrom=ite.com.tw;
	dkim=pass header.d=ite.com.tw header.i=@ite.com.tw header.a=rsa-sha256 header.s=dkim header.b=ZRBXVlNY;
	arc=none smtp.remote-ip=219.87.157.213
Received: from ironport.ite.com.tw (unknown [219.87.157.213])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44D3B606A33C;
	Fri,  4 Dec 2026 06:46:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44D3B606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ite.com.tw
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ite.com.tw
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ite.com.tw header.i=@ite.com.tw header.a=rsa-sha256 header.s=dkim header.b=ZRBXVlNY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=ite.com.tw; s=dkim;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=+KaJpqTxzm6t2zDyAgnkNk9jhKJ4w7JAim6fKj5WF1I=;
  b=ZRBXVlNYuFnzuEX70M4qvmxaNHnRFeAavl1BV723OdPmFVPQi3VSv0EN
   DF+WAkKpaWFU3PSyQJ02fs9zalgmORDAGhoy6BPYdIb/aQqjutywloPqN
   J8O2s5SVp3aLqThnCVu55mmh8D9t2tuviFk7I0I/fqFU3iWyqY+QANjfu
   baRQx8wT3zLDLlAAb0US8RqyfJqvonfIsAc10zJM65hvAjWtl69m15824
   VLKpmEIJpsYP3IE2nhLkeURXJF8KpMZZwTJ5CvOq3/9FBqiEO+49oDqQK
   NRf7HN166QfMwR1xT2Z/dgeIlOKlYHpaav02bjA/z9R3xC5iJoeoYkm7H
   g==;
X-CSE-ConnectionGUID: Vj5YgPS0SSaylPJ43H+EYA==
X-CSE-MsgGUID: nFSNzlbyQiuQ4d6sXoey8Q==
Received: from unknown (HELO mse.ite.com.tw) ([192.168.35.30])
  by ironport.ite.com.tw with ESMTP; 04 Dec 2026 14:45:51 +0800
Received: from jiraproxy.ite.com.tw (jira.internal.ite.com.tw [192.168.35.200])
	by mse.ite.com.tw with ESMTP id 6B46ji0P092252;
	Fri, 4 Dec 2026 14:45:44 +0800 (+08)
	(envelope-from ite_pd@ite.com.tw)
Received: from [127.0.1.1] (ITE01791W10.internal.ite.com.tw [192.168.37.107])
	by jiraproxy.ite.com.tw (Postfix) with ESMTP id 3629D2F06;
	Fri,  4 Dec 2026 14:45:44 +0800 (CST)
From: Amber Kao <ite_pd@ite.com.tw>
Date: Fri, 04 Dec 2026 14:46:27 +0800
Subject: [PATCH v4 3/4] dt-bindings: usb: ite,it8851: Add Amber Kao as
 maintainer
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
Message-Id: <20261204-ucsi-itepd-it527x-v4-3-0aa4ee23c790@ite.com.tw>
References: <20261204-ucsi-itepd-it527x-v4-0-0aa4ee23c790@ite.com.tw>
In-Reply-To: <20261204-ucsi-itepd-it527x-v4-0-0aa4ee23c790@ite.com.tw>
To: Amber Kao <amber.kao@ite.com.tw>, Jeson Yang <jeson.yang@ite.com.tw>,
        Yaode Fang <Yaode.Fang@ite.com.tw>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Amber Kao <ite_pd@ite.com.tw>
X-Mailer: b4 0.15.2
X-MAIL:mse.ite.com.tw 6B46ji0P092252

Amber Kao maintains the ITE Type-C PD controller support together with
Jeson Yang. Add her to the maintainers of the binding.

Signed-off-by: Amber Kao <ite_pd@ite.com.tw>
---
 Documentation/devicetree/bindings/usb/ite,it8851.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/usb/ite,it8851.yaml b/Documentation/devicetree/bindings/usb/ite,it8851.yaml
index 91e9e1824b07..370d6f7dced3 100644
--- a/Documentation/devicetree/bindings/usb/ite,it8851.yaml
+++ b/Documentation/devicetree/bindings/usb/ite,it8851.yaml
@@ -8,6 +8,7 @@ title: ITE USB Type-C Power Delivery Controllers
 
 maintainers:
   - Jeson Yang <jeson.yang@ite.com.tw>
+  - Amber Kao <ite_pd@ite.com.tw>
 
 description: |
   ITE IT885x and IT527x I2C-based USB Type-C Power Delivery controllers.

-- 
2.53.0

