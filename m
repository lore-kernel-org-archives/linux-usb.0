Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.77.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798711453;
	b=I5RTA0hP70C5qsZhHLBUw2SY6FOadpMut49GvfnaAFmfyddoC3frGAMZyy4HQC5jhIUs
	 VR3lYoWQNbt4CXcW/+SQfmbS2AWh0LLG5TNnxkWSvfZaWPlffm7NPYtgoYbyeoRrbgyZM
	 AuOEShPsKhNIGeCAKsXkwPx9Hu8CnwjB5pVDAPfhFMwCaXW82+qHbDXgFsoATOowU6cLI
	 9Rib1lF65Ut339EotY4iFnpEk6+JQHfyZsAUCVX/aGVJDGwY9Bhke3hukKUa8UEhVTP7d
	 1DYlG7Nvt5ldOMbYhl1mVs4RFg/9gmD1LeSkCmizPCOfyargQ32SNC6+7iVyQoEKj1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798711453;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Info-Out:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-JNJ;
	bh=qUbSrp2zS0YaIoqX9WaNuo33CfdXVmw20lMwwZLZzfc=;
	b=xW1YGg6knwGqHF5oFquuxIqTg+q75Gg7dC+xCSW+iesJiUeEqT04zZxZoNOJ+HyLoGVn
	 Q7qnR4iVZQduf4W9lsqTFQcSRaG6qm6/0QXQ9q0/qNey7RN0LrVsN7BOHSwH20oi/FBZ9
	 HJPGsJLcU2Ye9EBoAQFeWuLuKdj5BHm/CqRVlzZ8XvBXyBbCKGW1HInyuH6kCMp6D5RLJ
	 PaXKU0KymWCNwLSf9eCrMw8v3hSXteOE5r+SnSHL5yX49xSfCVwUloqFZ3Y4INIwzSrhp
	 peUeVC0KxpWHvu09pXrDl7yX37RBJTCC6hkuilc69/yyKn/hcO5pGr9p2lxqI8zY4Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=IiQAe4Yz;
	arc=none smtp.remote-ip=57.103.77.153
Received: from outbound.st.icloud.com (st-2003c-snip4-2.eps.apple.com [57.103.77.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63162606A693
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 10:04:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63162606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=IiQAe4Yz
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-100-percent-4 (Postfix) with ESMTPS id 4A92A1800206;
	Thu, 31 Dec 2026 10:04:11 +0000 (UTC)
X-ICL-RepId: 01a2cb8e-9e7e-7b89-a1ab-941e864a8a02
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1798711452; x=1830247452; bh=qUbSrp2zS0YaIoqX9WaNuo33CfdXVmw20lMwwZLZzfc=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=IiQAe4YzxXtJZROiZQldPf+RfMCgFLU88TRXKNdlEjjJds1+b2rIY48eF+OJwdQq2d4L3bCYr08cX3PJxjmn7fHZ5xbZJhs/s2gfuPIZ6nDOO+2vRJPlPcRM1LjFw/GzYLTvh1X+iGcBQ4L+cod0AUeqZbapzEjgcC2CYn2lhEC6GEUxZDB/LqzX8JYkcb/fkMprwjYElUrpb16ug2TdXvO8tYz1wIyIY9407uZ4eh+4qTb9wHuR07P0MCQWggBWBqgmrdqX24qfhRl1hQPXlJ/NhWw2BNCKWKw0pIk5dIIaf4Nwx3gU5H1RvYRh3KmJAr0isRcrOr3PHyMl0nwFNw==
Received: from localhost.localdomain (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-100-percent-4 (Postfix) with ESMTPSA id 8333418002EF;
	Thu, 31 Dec 2026 10:04:09 +0000 (UTC)
From: Yating Zhou <tingsyscl@icloud.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Matthias Kaehlcke <mka@chromium.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Wei Xu <xuwei5@hisilicon.com>
Cc: Michal Simek <michal.simek@amd.com>,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yating Zhou <tingsyscl@icloud.com>
Subject: [PATCH 3/7] usb: misc: onboard_usb_dev: add Microchip USB5734 support
Date: Thu, 31 Dec 2026 02:03:09 -0800
Message-ID: <20261231100313.16933-4-tingsyscl@icloud.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261231100313.16933-1-tingsyscl@icloud.com>
References: <20261231100313.16933-1-tingsyscl@icloud.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzOSBTYWx0ZWRfX2YlQvPGd1vYm
 VXVBPFMhMJSoPa3/dNQ2WxS8TQqdRvjQUPts+dEWXcMzHJE0iUETqMZp4sFmwcVMnuz8RhG3vnl
 hnFwWPRdZF5R3eFFdCZoUj9Be3SfmA4Cw6kL0izMZ3XdNQocmmPocmopmw1k7+NVM7urAQSNsHr
 BQwImYuqQoLL2efFwFZ0h1olQLnxDrEYF7X2Xq4FishNM2QibsLGbe7qSjb9vcrttkDmM/6NLJm
 LyN4K3hQXBU92YitVqhYDf8lb1l3XF6IowK+nDVq4E3tM4CxcO70Pqdr4MPMn248ntmNhK8chzJ
 aIxh8Gyu69YltHGaqWChLfrBjoOa7hSJeARhZavHk2X5LCGpYkIgvH3j2U64yk=
X-Proofpoint-GUID: prUOPE1A6LLOeB7DJZhoHdbzPYrq3C1d
X-Authority-Info-Out: v=2.4 cv=UfrE26SN c=1 sm=1 tr=0 ts=6b36289b
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10
 a=0u88_lx4zrEA:10 a=VkNPw1HP01LnGYTKEx00:22 a=HxOO8S7qDNDRVQTpMkN7:22
 a=xMDwETJtoVPTnyRVXtnQ:22 a=v3ZZPjhaAAAA:8 a=2m4CjBSkJvaieI3prE0A:9
X-Proofpoint-ORIG-GUID: prUOPE1A6LLOeB7DJZhoHdbzPYrq3C1d
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzOSBTYWx0ZWRfX+TRPNjyGiDUH
 7B/WE/9uD+lzDjqqrQV6gOjixFTuD8SDUwycAcPhPWTpnrAkYcO9oRyBqFrLupAYeyQJFJ09IpE
 n2B79Yef6FUM96CqVh52yIsWbcvL00k=
X-JNJ: AAAAAAABWZUHH2rpcaOfRKqvw3StJYWJ8R/nnwzfikrzyyIw0ZJpAa6XOrKFoeYfUST1yG
 KKZ4bqR1PzsBMFbsRMHwewlu+AFnnuLystQmROUZPK0cE1YLaBNXE0yWbb9RJrQDnLMru/
 OYHb0tZkRs91nYvuYdsT++Mgh1W8ioKppvTIW/1UJULpASa+U44Y3+i+4td8SVFqEgZI5V
 UJatIV4noDDdRcwTn9JNK+NLHfwYahwIE5IENDq1o5X7+7WEvCdrad/1A/3MJgDnMegDCX
 AQYrHiZFH56lVKe92jLVxMXvuZh3M97c/dUg2Br5D9AgKNLReVk8cVjjTvrgLEB4qxStpt
 K+uBRksSIq7tR8TLfXjhyycjwQPfI9SFV0dNQv4lbLPWTUaeYOkL6s7QruTs5U4rNO4bxf
 iJW+bRvRrXe1z3EFRJEsk3HWpd1twI0m92Uy5prG78nbs9R2E7c/Tbth/SnGhk7eX5gyi+
 C9pre38I0u3U3oXZlkG99Q3mO/oL9ZLNqKCXUdCmP+xxcoTHe3ZSRzP4RaHIq8iMZrk07W
 niGv04dDXDsIjCW9HXIKwY4PicSCQGWpjBb6MiICBxOT+f6/YwyoNHNC0Ld+A3uYDUQfIn
 Jy87E+uG5tkgb/V3HFatbxsjJ+OhnOm+CFymipb+vDfufSOswriFc5+GZo+8p7eG1Ctcb+
 cmzJXS5zbuLK6cYgjgOULk4ZLEXTYeZap2iAt3vaXeTQs7hV40H5Ix3XRqGgIVufzFseBI
 CZ6huipDIOhpPMKZd+pvtdf05szpy+gXWd7Vm3dGxOMqeOyDS3akIEBuIi+RV7f1jG1wTK
 yU6B1O7W/2LFDfKxf5tS+Jc48ahuPoP+Zdi34MahpDD7kXp0yUrZagsjTDxHXpKsN+kk/8
 oj03Vt+U/x/La4ghZC8wg8gQQS6v2cmLtbGTUub/OojkVs1urb7ijVyybj/cCKWZromFJL
 EA==

Add OF and USB device IDs for the Microchip USB5734 4-port USB 3.0/2.0
hub (0424:2734 and 0424:5734), used as an onboard hub on boards such as
HiKey960.

Signed-off-by: Yating Zhou <tingsyscl@icloud.com>
---
 drivers/usb/misc/onboard_usb_dev.c |  2 ++
 drivers/usb/misc/onboard_usb_dev.h | 10 ++++++++++
 2 files changed, 12 insertions(+)

diff --git a/drivers/usb/misc/onboard_usb_dev.c b/drivers/usb/misc/onboard_usb_dev.c
index b43d9d41d..c061d418e 100644
--- a/drivers/usb/misc/onboard_usb_dev.c
+++ b/drivers/usb/misc/onboard_usb_dev.c
@@ -670,6 +670,8 @@ static const struct usb_device_id onboard_dev_id_table[] = {
 	{ USB_DEVICE(VENDOR_ID_MICROCHIP, 0x2422) }, /* USB2422 USB 2.0 HUB */
 	{ USB_DEVICE(VENDOR_ID_MICROCHIP, 0x2514) }, /* USB2514B USB 2.0 HUB */
 	{ USB_DEVICE(VENDOR_ID_MICROCHIP, 0x2517) }, /* USB2517 USB 2.0 HUB */
+	{ USB_DEVICE(VENDOR_ID_MICROCHIP, 0x2734) }, /* USB5734 USB 2.0 HUB */
+	{ USB_DEVICE(VENDOR_ID_MICROCHIP, 0x5734) }, /* USB5734 USB 3.0 HUB */
 	{ USB_DEVICE(VENDOR_ID_MICROCHIP, 0x2744) }, /* USB5744 USB 2.0 HUB */
 	{ USB_DEVICE(VENDOR_ID_MICROCHIP, 0x5744) }, /* USB5744 USB 3.0 HUB */
 	{ USB_DEVICE(VENDOR_ID_PARADE, 0x5511) }, /* PS5511 USB 3.2 */
diff --git a/drivers/usb/misc/onboard_usb_dev.h b/drivers/usb/misc/onboard_usb_dev.h
index e425a94e1..86afc047c 100644
--- a/drivers/usb/misc/onboard_usb_dev.h
+++ b/drivers/usb/misc/onboard_usb_dev.h
@@ -30,6 +30,14 @@ static const struct onboard_dev_pdata microchip_usb2514_data = {
 	.is_hub = true,
 };
 
+static const struct onboard_dev_pdata microchip_usb5734_data = {
+	.reset_us = 5,
+	.power_on_delay_us = 10000,
+	.num_supplies = 2,
+	.supply_names = { "vdd", "vdd2" },
+	.is_hub = true,
+};
+
 static const struct onboard_dev_pdata microchip_usb5744_data = {
 	.reset_us = 0,
 	.power_on_delay_us = 10000,
@@ -140,6 +148,8 @@ static const struct of_device_id onboard_dev_match[] = {
 	{ .compatible = "usb424,2422", .data = &microchip_usb424_data, },
 	{ .compatible = "usb424,2514", .data = &microchip_usb2514_data, },
 	{ .compatible = "usb424,2517", .data = &microchip_usb424_data, },
+	{ .compatible = "usb424,2734", .data = &microchip_usb5734_data, },
+	{ .compatible = "usb424,5734", .data = &microchip_usb5734_data, },
 	{ .compatible = "usb424,2744", .data = &microchip_usb5744_data, },
 	{ .compatible = "usb424,5744", .data = &microchip_usb5744_data, },
 	{ .compatible = "usb451,8025", .data = &ti_tusb8020b_data, },
-- 
2.47.3

