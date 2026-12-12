Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797066993;
	b=boR+eJkeYgaXXCUEd9VmpuzgjnYCYif/R32K8lV5odsQXSuZ+H+5WzNfjkPGFCRwgiif
	 NQoQB4A/A06LV1R4nBYiDUvvhPG9IQDUgR9xTvHbm8UsD7vVBPwsqHkiauJYLiAf2uWdE
	 23hJLqSLFb8pr/R2Vzo6vOUi9ZlMSe6oK2MqWQFM5/F3AbtWeCf8KnLg7sqn78wHL4uTG
	 FoSpp3I2/uKeCknQ+Cgv/RtzXqHxRy0KhJ87OrrRwT4QHlv0hj4qI1+VmOurA7Chgq12S
	 tthdEBxweC40Ceq/SwM4A9HKDIUyCDpJdjOJDxVQBTr5f/tKyjZate/nS3ozntbuGng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797066993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qjTd8QLKJvmZLfTLj+p7pWXgdZ8m49gmLSWjanSngqg=;
	b=MmKgkRJpexTUi3kRA4ZxlS/UZ1GCaysD2DrOVb33kGrIg/hFjHD11wlE0yCKX4AR26UI
	 usFf0l6p4OLYTAT87/5U5b0baqszdq5f6BikQ3T8E/rcOuLTuKlSAHmT83Z3hfVvAjKO7
	 K5kLpwzNBVDIrdZFLVRbDqDt7iEi6KD0U1DUY6vG+0EgXH5J5zgFxVq4A/25mX95mFLRa
	 pQdWiwZZsAT83dbTXV6EM8r+RbJ2OY9d5R2NCxjbwMBD6bi/W7Lnj5QANl6iq665yHHzv
	 8jb6kSj0DngPUAVD39UzHGOqG8ak1hB+Y0+rcJq2+9nsRme6qOkm/SSyPdESRk4cd9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LEAVw12w;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E96C1606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 09:16:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E96C1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LEAVw12w
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-923e49b8d97so8886306d6.3
        for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 01:16:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797066992; x=1797671792; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qjTd8QLKJvmZLfTLj+p7pWXgdZ8m49gmLSWjanSngqg=;
        b=LEAVw12wPOS86TF2cAneWm5aliF8MjUoqlglH2EGzBzwt9GixhWjnOYDQdSnpM60e0
         yLdhrADFQ1sVMWrvljSAibtt2oimV/attvV8ydjbKqg4gARCw5C0FAVfeaUUGyVrvYAY
         UeGzGSKwDR2Qcjl2/x1i02z5Fd5K/xvp5RFAxbg9iPAnbpXs42kp7KDwSkY3f0wv9mc8
         IgOQ6F4r/9gXVpw0sND032BloIAFwQ+/iOr33e5ttUOMT2tyAnHXADzo/MNpkhQ9kBQP
         6YqBMWAmDA89z+dCzszBrximHGbN4JwXRCZ9xymDz0yO+uqIurfwLBb0IA5CczLSW2Aj
         9sNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797066992; x=1797671792;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qjTd8QLKJvmZLfTLj+p7pWXgdZ8m49gmLSWjanSngqg=;
        b=CL6HxzUaht5bCogiEzJfmapKicpiceO++E8I6fou3Xi/bSC5TWjHh8sdpihcixRe2P
         rTLR5ivFWMww7lS+P+Tfx07m55WXZqfp4mv66zy4JFx5K3XlXd8HCVQBNZCC6f1xfsEO
         oCipaihD3oD1kGoAPAjxUNT3D/+olduMNTF12A8fmQYOgqOucqeRbxO69QnZFx10KUZG
         TmFv4BNgzGpGmA8pMRXe51NMpz5gAF05YdoRP2ptJsrnhPnwQmySW/3yCmLQ0GSOk12s
         gHKhlh3POIRiZblQppsu61br4ePX86d7fUgqqI6P7c4JIqej2GbLMv9WPGKLnlbq9gXS
         pOqg==
X-Forwarded-Encrypted: i=1; AL+hErHocbJaKXwdVofG+pSL74sK1h+7SHFpSZ0os/H1LBFiNMbyEFCSu+jyMjWo/+ogNv62akmwxVQYd8A=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9Ko6iSewmCS5hKFWWyvN8QoQylrzOQ6Fp6OWxh71j6CDvB/WG
	GXSUV8BdPAzZpAkKqIjieq2kBm0uXdAvSYaP9emE3+cpOuyaDgA8Lar3
X-Gm-Gg: AZFdTZcJqJMUNJ3K8wRiIe8M6eEJau/APCbFob4MsE7+Peq300Jx2dNeQekc2uBIESD
	a6VJdId1S1kHJCTFfwqOjBTeNnPWMSL9yR0M4GLmZR+yacu9uUd+p8DnO6//BGrVa/vx9s/GKT1
	UjkGqxQjT40DeLX99h28WOl90bfU98B4CCnOwcetGa+LjHxhOnBoFd+eEcHrTHEhqoLuAoetGuv
	kw20sQpUj94kzhSLo3G1gG+d706rAa33SpFQXAl0rvv/SVEnJM3pg93XgE1eipoBuaF2VzaCjBJ
	OBjriyko+DrSO3vZ3R5IqEFWYfiw9qQxwUPilLyzKdKhwvC2RdwuoTN8FqPQD+UHX0rFICRHU6T
	vNG/Ebgy87T2+jfNLFR+YCH1d18XgTJMYka57QPYZ4OcmJLV5g1nSd+XZRqU9A8UuxECCWWOxl3
	97HKfiGGbcOpmsNDBFfFMIm8lEiTJxELUsZKZB9HZoNDIYTKXDnJReDlLO/EIn0MsHdnL9nlSle
	zLrXCQXvoN0xmyM0pYB2P9wOc0bwUnO0dWhu7lpixVxYs3HatBM7p8FqobOvb113/+GcFpskq7s
	KHPbYH9F48ZJaPsFjpaOVnXzP0lndyW0RTN4x/LDuA9QuGzSzhiShsy+iXw/41sGA4M0pwiajSs
	bCvjOAiP8s8A=
X-Received: by 2002:a05:6214:258c:b0:921:6ddf:1019 with SMTP id 6a1803df08f44-923f5e734c9mr22524456d6.49.1797066991959;
        Sat, 12 Dec 2026 01:16:31 -0800 (PST)
Received: from mango-teamkim.. ([129.170.41.73])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3f11cc0sm41236436d6.39.2026.12.12.01.16.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 01:16:31 -0800 (PST)
From: pip-izony <eeodqql09@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Andrei Kuchynski <akuchynski@chromium.org>,
	Benson Leung <bleung@chromium.org>,
	Jameson Thies <jthies@google.com>,
	"Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>,
	Johan Hovold <johan@kernel.org>,
	Hsin-Te Yuan <yuanhsinte@chromium.org>,
	Jacob Riff <jacob@riff.dk>,
	Prashant Malani <pmalani@chromium.org>,
	Abhishek Pandit-Subedi <abhishekpandit@chromium.org>,
	Kyungtae Kim <Kyungtae.Kim@dartmouth.edu>,
	Seungjin Bae <eeodqql09@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] usb: typec: ucsi: Use the Swap to DFP/UFP bits for the data role capability
Date: Sat, 12 Dec 2026 04:14:25 -0500
Message-ID: <20261212091424.300357-2-eeodqql09@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Seungjin Bae <eeodqql09@gmail.com>

ucsi_register_port() derives the data role capability of a connector only
from the Operation Mode field of GET_CONNECTOR_CAPABILITY. It reports
TYPEC_PORT_DRD only when the DRP bit is set, and reports TYPEC_PORT_DFP or
TYPEC_PORT_UFP for an Rp only or Rd only connector.

However, the data role swap capability does not depend on the DRP mode.
UCSI 3.2 Table 6-17 says the Swap to DFP and Swap to UFP bits are "valid
only when the operation mode is DRP or Rp only or Rd only", while the Swap
to SRC and Swap to SNK bits are "valid only when the operation mode is
DRP". USB PD 3.1 Version 1.7 Section 6.3.9 also says that "DFPs and UFPs
May have the capability to perform a Data Role Swap", and that the Rp/Rd
resistors do not change during the swap.

As a result, an Rp only connector that reports Swap to UFP, or an Rd only
connector that reports Swap to DFP, is registered with a fixed data role.
data_role_store() in the typec class then returns -EOPNOTSUPP before
calling ucsi_dr_swap(), because cap->data is not TYPEC_PORT_DRD.

Report TYPEC_PORT_DRD for an Rp only connector that reports Swap to UFP,
and for an Rd only connector that reports Swap to DFP. These bits are only
defined since UCSI 1.1, so check the UCSI version before reading them.
The power role capability is not changed.

Fixes: ceeb162500c3 ("usb: typec: Separate the definitions for data and power roles")
Assisted-by: LLM
Signed-off-by: Seungjin Bae <eeodqql09@gmail.com>
---
 v1 -> v2:
 - Use the UCSI_CONCAP_SWAP_TO_{DFP,UFP}_V1_1 field names, which
   fixes the build error reported by the kernel test robot.
 - Read the Swap to DFP/UFP bits only when ucsi->version >= UCSI_VERSION_1_1,
   to avoid the warning on UCSI 1.0 controllers.
 - Change the Fixes tag to the commit that introduced the cap->data logic.

 I found this by static analysis and have not observed it on hardware.
 Section 6.5.9 of UCSI 3.2 says "If the operation mode is DRP, bit 2 will
 denote whether connector will accept any data role swaps that may be
 initiated by the port partner", which conflicts with Table 6-17. I have
 reported this to the USB-IF.

 drivers/usb/typec/ucsi/ucsi.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index 9e453d216c16..464c4dba2303 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -1861,12 +1861,19 @@ static int ucsi_register_port(struct ucsi *ucsi, struct ucsi_connector *con)
 	if (ret < 0)
 		goto out_unlock;
 
-	if (UCSI_CONCAP(con, OPMODE_DRP))
+	if (UCSI_CONCAP(con, OPMODE_DRP)) {
 		cap->data = TYPEC_PORT_DRD;
-	else if (UCSI_CONCAP(con, OPMODE_DFP))
+	} else if (UCSI_CONCAP(con, OPMODE_DFP)) {
 		cap->data = TYPEC_PORT_DFP;
-	else if (UCSI_CONCAP(con, OPMODE_UFP))
+		if (ucsi->version >= UCSI_VERSION_1_1 &&
+		    UCSI_CONCAP(con, SWAP_TO_UFP_V1_1))
+			cap->data = TYPEC_PORT_DRD;
+	} else if (UCSI_CONCAP(con, OPMODE_UFP)) {
 		cap->data = TYPEC_PORT_UFP;
+		if (ucsi->version >= UCSI_VERSION_1_1 &&
+		    UCSI_CONCAP(con, SWAP_TO_DFP_V1_1))
+			cap->data = TYPEC_PORT_DRD;
+	}
 
 	if (UCSI_CONCAP(con, PROVIDER) && UCSI_CONCAP(con, CONSUMER))
 		cap->type = TYPEC_PORT_DRP;
-- 
2.43.0

