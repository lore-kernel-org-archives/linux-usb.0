Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.77.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798711452;
	b=p+eVW50mxBJcTad6MxSgwJZRIZM2Xz9RFw0lIXbfOfzH9qu7X3HUIHzNtmZkvtk6FXbD
	 585gaDBo8CYjgMws7QAGz9G4kmoop2g/C3fclSZgXPUu/72vM4UVjbq+y39YaZ0ii9Ls+
	 bejofQffUl99tghwjJIKgB2IMC3Tm/NA+VmsIsFjm9ael79Qzeo+rA42G7pjHKVjCPK+r
	 orHIaWtueYGzUOyYKkCb2qeotx8qJeEre1HUCYxJXmBKAZhr93KuLAOWcPh7zsJeQNZEk
	 aLvK9zNclLhkCNZXzsbAhWMF8xZuHHWoZpRnC0flS8IUK3A+BT2hW7hijiNyFDdvFQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798711452;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Info-Out:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-JNJ;
	bh=ANZeRFWDTR7KbcGtqkQ/B2HShDwh9oYhJ4PWEy/yJcc=;
	b=yBLVITylVSw9Mi/zEXJTOlGFPcH+5xpBVoDieM5sj8qn/dGKEdvFP16TIhw8ZzMdXHkD
	 nOmiR5Ir5s/rcCDPiDLaIdhadIgNwxerBwV30Atad08/HghAblYIQ+YIy/ejMuWE1u7t1
	 axJVxokVIw6eNvX+sqnfXXkOSusBWEdkFR+22k4EbXPx8norvHLrh9oDsaT85Wj/6iQ+5
	 Cqk2ty3ySTHe2+7g+XkurTGuHMq56Rq7qSHQs6JcMaNsVv+zzaBY5d/8Er6KYoCAVgHMX
	 C5xBawRgxTm5yoeNbY3VrXWsutX33lr9zqm1OTH/OUK9k+VgBf90z0qDIoz7OkSP0UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=AzLUP4ee;
	arc=none smtp.remote-ip=57.103.77.221
Received: from outbound.st.icloud.com (st-2003a-snip4-11.eps.apple.com [57.103.77.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B67F7606A68B
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 10:04:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B67F7606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=AzLUP4ee
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-100-percent-4 (Postfix) with ESMTPS id 2BF91180055A;
	Thu, 31 Dec 2026 10:04:08 +0000 (UTC)
X-ICL-RepId: 01a2cb8e-922e-7498-ab95-779cd53b240b
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1798711450; x=1830247450; bh=ANZeRFWDTR7KbcGtqkQ/B2HShDwh9oYhJ4PWEy/yJcc=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=AzLUP4eeqiynvg8zC0III1OJ35s4C6TJKIy/By2/b9NrV/Mj1Q2GhGiY9ph9TAcQLvRBpEnKIBZfQEDNOb4gBPdcLZQr373a2Ch5OOWHKEZ1FyNfWHJsGkSuJPjmo1Pz3cunkybx0zvOgr/UynlykXgvKZmxa4NBPW3FaAk5b/9J57UMGpj0Ws/XOMU3BnAy9IUF6iywGA29ePw9OgTro15gL9fBT97i9O+pboRtlxJ/8HWdNxN9gQjGn+GW6NOnl0kTWR6YFCeBapXaeORGlGifmSTbY+4lZ6FxlJAjh7AXdfrrTDTRDHuPS8/dQV+L5hnOSntnfLI6kiyHOZmDpg==
Received: from localhost.localdomain (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-100-percent-4 (Postfix) with ESMTPSA id 159931800116;
	Thu, 31 Dec 2026 10:04:05 +0000 (UTC)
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
Subject: [PATCH 1/7] usb: dwc3: drd: only populate connector child node
Date: Thu, 31 Dec 2026 02:03:07 -0800
Message-ID: <20261231100313.16933-2-tingsyscl@icloud.com>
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
X-Proofpoint-GUID: csy-e05JZgYHv0szW_ZbjBfmxkLSXCrb
X-Authority-Info-Out: v=2.4 cv=b84ncdGx c=1 sm=1 tr=0 ts=6b362899
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10
 a=0u88_lx4zrEA:10 a=VkNPw1HP01LnGYTKEx00:22 a=c8vfPlyRl1mTKFn8zNL0:22
 a=bDOeu6LTRK7_zQhwhcr3:22 a=v3ZZPjhaAAAA:8 a=6G53T_ybSpK1TplnqnAA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzOSBTYWx0ZWRfX/pXBqBnq3bzc
 6qdaID4Detf3NhQpc/0hDNUUHlays79i+kSe/aEkZbIrmqoYYaPP5H2xC7LYRopoA5/KAcrFfls
 AP08wwMwwDSGESX1kNE61jCBOEjPnvs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzOSBTYWx0ZWRfXzt/Rh+vQjpli
 G4ZW1qXYw+7z86gaukHFSeYNYxBnihOlHt0ehZ7sErFqHJH9cbyYdmfqvgnYm1GWiQPpB04DcCC
 TTwLOgvlOCaopgYmcNGLQUdxVcCFgn3L09CdLtV79Z4oSw4NdgPFsoRzBPbM+d+ip5hRN6g0rVo
 joNgaMSSD28997fxhZh30mQUuXUJmUlWBTfwp13LjP41gxAtGbU9vjp4QPfA7S6wI4CsqXc5YEB
 4W3jY43BU2ZjrtvaZ5T3xzgZPXO2IDX6KsuS/Hjx0hfP2IX/4hoZEMY3KNTLjAy/dlYIzBri4Y0
 DM0YjPlnHh6fuh6AGVAMidXDcxjqHSSlOfZT0acwuWfeUHU8aT1jGn+iqABgJ0=
X-Proofpoint-ORIG-GUID: csy-e05JZgYHv0szW_ZbjBfmxkLSXCrb
X-JNJ: AAAAAAAB10YmoP/kHkq9ZjJnW0ds9eY7asYDveO0LWeqzGz4R50W5ltFum/Eivp/zy2q5E
 6+S5htEnVVy727H5l1csyNgXO4MJuPws5gKGZFnL39tIJcKSklQawjrXm43gEhee6ZHDSe
 LFKv9Teg9xY/8Jf29jHfXYI5d3vF3fSTeTJW6g3tI2RT+k7N152XN2yGLOHIJ+LCW3SLbm
 Xguv9BNWy8cNlUfigo/FoqMmPOcJ3b4I0AHyvlQMsXq+gbvDJvv6cNpXojCq0/4c3Bv6s+
 A4WaHl6ByaKDesnaFc56AuHIOP4xo5qEEOayYcQYZm/Oa7pHFDPYdV+wbqoixb7w2VqdN2
 1qpEFECrOQ1DLGyd2ij+YaYQnZaBjQaqCX1cAxSfK/AW1IobBlSBGArtJ4ofKSsYeQgPGS
 eHIOVGudBlJY+pGtgBUCi68glfsm9aIT8twJFkuaixb6gZEPBSe3ZS5AYn1JlTSv5WwgkJ
 VlmkzC8qD6JDq6sXSFHvCIyXoxasFPxBCgeIpVq6d/wdjj4f3NiPflzdhH0328FdjmkM3A
 xHgMCwFw5ZRe3XE8E/rUm8x8pTeBlh2natwMluHPtrHCSHcBqHS5+/zpWoBvY2aeKcLzvn
 XSiDu5BCJbjsma4sNAvbUQgw5YAtOYpoVncEb/+1Zz3I27nRTH5aaZi77qUWhBd19WbK2g
 +SmMvzRs4gG/yGt++vradXwjZSQZQP/Ni/2chwKCtPF1btMSj+ANgS/3v690f6TLO6ELbX
 t1/WwitXuHHttTgM5WfoLazEAj1ou8DqM/lnAamHmbhf7CVP89XGCML+t/RV6OjxtTKCsP
 AMm5IjRPTUrUvib+KZ7r6QHVs6wyLEXPoDS8LfRs818aYZkZWvzVws5VcfeQz1ka534jxf
 dynkhqnrJHLL5TiOMf94F02/uHMtTqNQnuK+wsK/u+q/7B8wOjya0ABKbxeKZJIAc=

dwc3_setup_role_switch() calls devm_of_platform_populate(dwc->dev) to
instantiate a direct DT "connector" child node when present. However,
snps,dwc3 nodes with host or OTG capability can also describe hardwired
USB bus children (such as onboard hubs under usb-hcd.yaml).

Calling devm_of_platform_populate() on the whole dwc3 node creates
platform devices for every compatible child, including both peer hub nodes
of an onboard USB 3.0/2.0 hub (e.g. hub@1 and hub@2 on HiKey960). That
causes onboard-usb-dev to probe twice, breaks onboard_dev_create_pdevs()
because OF_POPULATED is already set, and prevents hub_disconnect() from
powering down the hub when dwc3 leaves host mode.

Populate only a direct "connector" child via of_platform_device_create()
with a devm cleanup action, leaving hardwired USB children to USB core.

Signed-off-by: Yating Zhou <tingsyscl@icloud.com>
---
 drivers/usb/dwc3/drd.c | 41 ++++++++++++++++++++++++++++++++++-------
 1 file changed, 34 insertions(+), 7 deletions(-)

diff --git a/drivers/usb/dwc3/drd.c b/drivers/usb/dwc3/drd.c
index f3e37d383..5893b0319 100644
--- a/drivers/usb/dwc3/drd.c
+++ b/drivers/usb/dwc3/drd.c
@@ -8,6 +8,7 @@
  */
 
 #include <linux/extcon.h>
+#include <linux/of.h>
 #include <linux/of_platform.h>
 #include <linux/platform_device.h>
 #include <linux/property.h>
@@ -501,10 +502,18 @@ static enum usb_role dwc3_usb_role_switch_get(struct usb_role_switch *sw)
 	return role;
 }
 
+static void dwc3_connector_destroy(void *data)
+{
+	struct platform_device *pdev = data;
+
+	of_platform_device_destroy(&pdev->dev, NULL);
+}
+
 static int dwc3_setup_role_switch(struct dwc3 *dwc)
 {
 	struct usb_role_switch_desc dwc3_role_switch = {NULL};
 	u32 mode;
+	int ret;
 
 	dwc->role_switch_default_mode = usb_get_role_switch_default_mode(dwc->dev);
 	if (dwc->role_switch_default_mode == USB_DR_MODE_HOST) {
@@ -525,18 +534,36 @@ static int dwc3_setup_role_switch(struct dwc3 *dwc)
 		return PTR_ERR(dwc->role_sw);
 
 	if (dwc->dev->of_node) {
-		/* populate connector entry */
-		int ret = devm_of_platform_populate(dwc->dev);
+		struct device_node *connector __free(device_node) =
+			of_get_child_by_name(dwc->dev->of_node, "connector");
+
+		/* Populate connector child only; USB core owns bus children */
+		if (connector && of_device_is_available(connector) &&
+		    of_property_present(connector, "compatible") &&
+		    !of_node_check_flag(connector, OF_POPULATED)) {
+			struct platform_device *pdev;
+
+			pdev = of_platform_device_create(connector, NULL, dwc->dev);
+			if (!pdev) {
+				dev_err(dwc->dev, "failed to create connector device\n");
+				ret = -ENODEV;
+				goto err_unregister_role_sw;
+			}
 
-		if (ret) {
-			usb_role_switch_unregister(dwc->role_sw);
-			dwc->role_sw = NULL;
-			dev_err(dwc->dev, "DWC3 platform devices creation failed: %i\n", ret);
-			return ret;
+			ret = devm_add_action_or_reset(dwc->dev,
+						       dwc3_connector_destroy,
+						       pdev);
+			if (ret)
+				goto err_unregister_role_sw;
 		}
 	}
 
 	return 0;
+
+err_unregister_role_sw:
+	usb_role_switch_unregister(dwc->role_sw);
+	dwc->role_sw = NULL;
+	return ret;
 }
 #else
 #define ROLE_SWITCH 0
-- 
2.47.3

