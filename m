Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798710172;
	b=VfyD7pW8pOQqxU9ZYkMnQjVapGDhHtTfbbb47RUxHL+Of3K0rgi3YIn3Vjnbnq9QmURC
	 Wjt4O8nSL7c6e8vOJEXdOvv96vpaQuMhtOLboe+ydjcvvGwiKuqjKJW8UV+DNc5RpIeln
	 2v/O5bBHL5dl+afgg5+T7uvDubfimOuvJd6Y+A9mxqz0hGK6rgp9tKUKUvoetS7v3xKAR
	 9RPljhh7lTkZQX4kaN8u0ho3yFjzf66dsgx28m6bUwS7DvYjf2g9fnYFQ0ohYYIZJWX6H
	 zBihtQNX90oxb3SofxmXo2GT4hvE5JhuFSX98zZsGgHe6l2tM5ZvJvZcsBEiq8JNMsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710172;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=2XWNFC5Z4IXPxGpUDTt8YX325fazTaTwokD3/QjT1ZY=;
	b=OJ8tV09C3ZguaKf8WJJtOtc22hcB934f5oS4za2MM0zUefr0pJqottI9TeP/N0jAW9y9
	 YpUVrmAxYWy1sVVdOUuZb3RqiIpbz0OMgBUm0t2qqtaI0Vn81m4pjzWbgbvhYeoFjtJZ3
	 v34qzY8RIYYS5sTh+yLaYnWnZWIrqZMfx6QqCm9STcBG2W8Gze5+bViifZ/Yh+UZdS5GJ
	 ntirQMiqHPku734WFsCC4aKd12Pgj68ETyglxk341kkAtvSV084F5G4+PpfQnVSyIa5pz
	 5nlNQsQ6ayh8yqgfwSAMU8J9ZFQ2huZrACk16yIOjpx2XJrNWauRSV4DH7wo77gUjbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lNyfBO36;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C694606A31F;
	Thu, 31 Dec 2026 09:42:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lNyfBO36
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798710171;
	b=MmWeTdOVCynZNzNtqnkodZ08+R19b60jo1uV50BUEsXeN3AQR/WoFMXuci0tlCsEqJ+5
	 hadn58pclqxClTQjsI/7MfIxGoXL85RbvO6RVuUu46dPynD3BIRBQ1P0tO47odBVkydmo
	 QjZFHHWG+oTlzVFaA2Y7dHrzVZlivdx7AfRDSFki88ICNTVAuyu9k+7Hg5IiCO7bocXZJ
	 4WycriefVJBFifyuCn/Tn3MjcCMRniKUAWCB/0UcqCCy03MfX+Ql8B9SCcCrvCFu9fR8a
	 SrnBZ7/Rvg40H/8sqoEX2NNobtS13a/Sjep51BKchADiykhkCagCiw2I0jK8HfBhYBw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798710171;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=2XWNFC5Z4IXPxGpUDTt8YX325fazTaTwokD3/QjT1ZY=;
	b=YMJKoKRYacEN+t9PYzUIvM7gvoxf2kcivUs+4p/dsKRlBo6Q/CsiLgbOx2dG4oIS+v6v
	 zsLrYxzZvmjMbjuOkCJ+Nr3hCh9yHP09OHXppnMrESFob1tnC5rHeSx6p9AZ3hRGKO52m
	 ptDbynHLjHVBIVx6DSBKLQTuHdVoNI+GtTCBAKevD6n58yEc5kBubueiEMjf7jcdonvPW
	 k84y9OFhfPi5aWHI8myiDEC6fWv+LWVEc5+wpQYD5qmGNOYxgstkWremCs83scHhehTE4
	 72CdgPcY0VNmK2HE0Ttb5NFW4AEc3yPBOrLZJF6JX81xUWayf22QqbA7Nzp1/YBE4Qg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E22CF1F000DA;
	Thu, 31 Dec 2026 09:42:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798710171;
	bh=2XWNFC5Z4IXPxGpUDTt8YX325fazTaTwokD3/QjT1ZY=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=lNyfBO36GRN7bS/8Ea1mc2gyYLE4Vfbsmb3WXggbsMx8C7kqNjx6g/wUaBaXPuLrc
	 zCmTQDvaErtS/3eNkpNNsiFIMCEe5HcQsd7XG2hYN1d0frq3BTYuiFjmuDnFuTGSnf
	 GnQI61+USVwxR0o8Gw3eN077wppMz/TMK6g1XUnd6oHvkVoHt7NZAc6i6xCEG8i3Aw
	 paiCSXOo7oFbH3tdSNQHK8AR+JdIYIZdMT/dKddP6BHYHeaAGVLxeY/WaUAcvDX1B4
	 cT7lhPFSYWPaHt0Fbo6y/nGojacxwoaVe2AJqpBpfJqWD56elRKtEA8LQMS9sUdvFE
	 inuWdITNVqWQA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 41D6158E21;
	Thu, 31 Dec 2026 09:42:50 +0000 (UTC)
From: George Moussalem via B4 Relay <devnull+george.moussalem.outlook.com@kernel.org>
Subject: [PATCH v5 00/13] Enable USB3 for Qualcomm IPQ5018
Date: Thu, 31 Dec 2026 13:42:40 +0400
Message-Id: <20261231-ipq5018-usb3-v5-0-487dc1ef1241@outlook.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/12PQW6DMBBFrxJ5XUeDJ6Z2VrlHVUUGxmWUgokNK
 FXE3WtoKjVdvsV/ev8uEkWmJI67u4g0c+LQZ9AvO1G3rv8gyU1moUCVYAAlD1cNhZFTqlAeKmV
 sVVBTlCTyZIjk+bbp3t4z+xg6ObaR3K8EwSoL5qDA7hEwI8pCXieuzzxcps7F0wrc1/s6dKuz5
 TSG+LUVzmo1P2IK9RwzKwnSeNS6efUeyJ/CNH6GcNlMa86Mf+ZK/5tjnqOtCKzWrnTueb783Iu
 U8xKPj4/L8g0cG8ryQgEAAA==
X-Change-ID: 20260803-ipq5018-usb3-4b289b1ed16e
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Nitheesh Sekar <quic_nsekar@quicinc.com>, 
 Varadarajan Narayanan <quic_varada@quicinc.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <quic_wcheng@quicinc.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-usb@vger.kernel.org, 
 George Moussalem <george.moussalem@outlook.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Stanislaw Pal <kuncy7@gmail.com>, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798710168; l=8722;
 i=george.moussalem@outlook.com; s=20250321; h=from:subject:message-id;
 bh=K0H8Nsdy4X2h0ioBHWMxAx5/+OrNE3LJSwNPjdJeBmQ=;
 b=n41cjBu7W5tRCV/gqgdcANNsIwQ7Mn+is/7dG2lG9UkxONmIZdTcEqktGoBCorFT81LXl8apJ
 pFcExPGYILfC0xFeR8Oafq9fc2tR4GJeNhxOZ5pAgx5OPUh6o9N1Jhl
X-Developer-Key: i=george.moussalem@outlook.com; a=ed25519;
 pk=/PuRTSI9iYiHwcc6Nrde8qF4ZDhJBlUgpHdhsIjnqIk=
X-Endpoint-Received: by B4 Relay for george.moussalem@outlook.com/20250321
 with auth_id=364
X-Original-From: George Moussalem <george.moussalem@outlook.com>
Reply-To: george.moussalem@outlook.com

Patch series adds Qualcomm 22ull Super-Speed USB UNIPHY driver support
present in Qualcomm IPQ5018 and IPQ5332 SoC which is required to enable
USB3. This PHY is interfaced with SNPS DWC3 USB and SNPS DWC PCIe.
Either one of the interface can use it via the mux selection present in
the TCSR register. Current patch series adds the support for UNIPHY with
DWC3 USB.

The series is now split into 3 parts:
1. Flatten USB Controller Nodes on IPQ SoCs (merged: 20261001-ipq-flatten-usb-v4-0-486a4d5ede30@outlook.com)
2. Enable USB3 for Qualcomm IPQ5018 (this patch series)
3. Enable USB3 for Qualcomm IPQ5332 (ready to be submitted post merging 2)

link: https://lore.kernel.org/r/20261001-ipq-flatten-usb-v4-0-486a4d5ede30@outlook.com
---
Changes in v5:
- Rebased on top of tree.
- Removed inline keyword from *get_resources functions as suggested by
  Mani and updated commit messages accordingly.
- Removed driver specific PHY type enum and instead use the generic PHY
  type macros in dt-bindings/phy/phy.h. The driver did not use the enum
  anyways to distinguish between PCIe GEN2 and GEN3. It does now between
  PCIe and USB3.
- Removed dependency on below series which got merged:
  20261001-ipq-flatten-usb-v4-0-486a4d5ede30@outlook.com
- Link to v4: https://lore.kernel.org/r/20260908-ipq5018-usb3-v4-0-b789702f0695@outlook.com

Changes in v4:
- Reverted change to rename the binding file.
  The qcom,ipq5018-uniphy-usb3-phy compatible string is added there.
- Removed redundant #clock-cells and #phy-cells constraint
- Updated description of CONFIG symbol to reflect it is a combo
  PCIe/USB3 PHY.
- Added separate patch to remove unused of_device.h header file
- Added separate patch to drop unused phy_to_dw_phy() macro
- Left names of macro definitions unchanged.
  This can be revisited in a future patch submission if deemed necessary
- Inlined reset_control_bulk_assert instead of using a single-use goto
  as suggested by Konrad.
- Replaced regmap_set_bits with regmap_assign_bits and pass the enable
  argument directly to the function.
- It's worth noting that I left the logic to register 1 phy in this
  patch unchanged despite Konard's suggestion to register both
  (PCIe and USB3) to avoid changing the existing binding for the
  existing PCIe phy instances in ipq5018/ipq5332. Although the silicon
  is capable of supporting both PCIe and USB3, the instances in scope
  are wired for single mode only. The next patch set will register both
  PCIe and USB3 PHYs for the combo PHY instance in IPQ5332 and use
  #phy-cells to select the right PHY in the respective PCIe and USB3
  controller nodes.
- Updated clock order of the IPQ5018 USB3 PHY node to match the order in
  the binding file.
- Corrected commit title of last patch to enable the USB3 PHY on the
  IPQ5018 RDP432-C2 board.
- Link to v3: https://lore.kernel.org/r/20260825-ipq5018-usb3-v3-0-39be0955a6aa@outlook.com

Changes in v3:
- The biggest change of this revision is that it does not create a new
  driver but instead adjust the existing qcom-uniphy-pcie-28lp driver
  for which the binding is also updated. Both the binding and the driver
  have been renamed to reflect the updated scope for both PCIe and USB3.
- The description of the qcom,phy-usb-mux-sel property has been updated
  based on Krzysztof's feedback to clarify that PCIe is the default mode
  (with absence of the property) and that the property is only used to
  select USB3 mode.
- Updated the driver using multiple patches to:
  - Rename the driver (incl. symbol) and change scope from PCIe to PCIe
    and USB3 combo PHY, existing compatible strings remain unchanged.
  - Refactor and simplify the phy initialization register/value pairs
  - Use bulk reset_control API to allow for uniform way of acquiring and
    managing resets for both legacy (unnamed resources) and new (named
    resources) to maintain backward compatibility.
  - Add support for the USB3 PHY instance on IPQ5018 SoCs.
  - Add support for the combo PCIe/USB3 PHY instance on IPQ5332 SoCs.
- Updated the compatible string of the existing PCIe PHY (instance 0)
  node in the IPQ5332 SoC devicetree to reflect it is a combo PCIe/USB3
  PHY. In addition to the existing PCIe-specific resources, added the
  clock and resets required for USB3 support. The node is now used for
  both PCIe and USB3 PHYs, and the correct PHY instance is returned
  based on the phy-cells argument.
- Added a patch to enable building the driver as a module (which was
  missing for the original driver).
- Updated Praveen's email address to praveenkumar.i@oss.qualcomm.com
  including his SoB tags and retained his authorship of the original
  patches.
- Moved patches related to flattening the USB controllers nodes to a
  separate patch series:
  link: https://lore.kernel.org/r/20260825-ipq-flatten-usb-v1-0-5c1f3170bbe9@outlook.com
- Moved patches related to enabling USB3 for Qualcomm IPQ5332 to a
  separate patch series (to be submitted).
- Link to v2: https://lore.kernel.org/r/20260812-ipq5018-usb3-v2-0-8f355d7ff0ef@outlook.com

Changes in v2:
- Rebased on top of master tree
- Included support for IPQ5018
- Changed bindings filename to match compatible string
- Dropped items from compatible list in bindings file
- Added required block in bindings file
- Removed double space of reset property in example in bindings file
- Added branching logic based on compatible string to define the right
  clocks per SoC in bindings file
- Renamed phy driver to phy-qcom-uniphy-usb-ss-22ull.c
- Added missing error handling uniphy_usb_init in phy driver
- Changed to use devm_clk_hw_register_fixed_rate to register fixed rate
  pipe clock
- Changed to use devm_of_clk_add_hw_provider to register clock provider
- Release exclusive get of vdd and changed to devm_regulator_get as the
  regulator supply is also acquired by the m31 USB2 phy driver
- Inlined acquisition of clocks to phy probe function
- Use reverse xmas tree sorting of variables in phy driver probe
- Moved USB mux selection away from phy init to probe as it needs to be
  set before the controller is taken out of reset.
- Flattened the USB controller nodes in line with latest bindings and
  flattened driver approach for both SoCs.
- Set clock frequencies in IPQ5018 controller node to ensure they're
  parented correctly and override any freqs set by the bootloader.
- Removed patch to add usb phy node for IPQ5332 as the pcie0 phy shares
  the same MMIO as the usb3 phy. Hence, chose the approach to override
  the compatible string of said node and assign the right clocks, reset,
  and related properties upon enabling it as a USB3 phy instead of
  adding a new node with the same unit and reg address space.
- Link to v1: https://lore.kernel.org/r/20230929084209.3033093-1-quic_ipkumar@quicinc.com

---
George Moussalem (13):
      dt-bindings: phy: qcom,ipq5332-uniphy-pcie: Document the IPQ5018 USB3 PHY
      phy: qualcomm: qcom-uniphy-pcie-28lp: Convert to PCIe/USB3 combo PHY driver
      phy: qualcomm: qcom-uniphy-pcie-usb3-28lp: Remove unused of_device.h header file
      phy: qualcomm: qcom-uniphy-pcie-usb3-28lp: Drop unused phy_to_dw_phy macro
      phy: qualcomm: qcom-uniphy-pcie-usb3-28lp: Refactor init regs table definitions
      phy: qualcomm: qcom-uniphy-pcie-usb3-28lp: Use bulk reset_control API
      phy: qualcomm: qcom-uniphy-pcie-usb3-28lp: Assert reset on clock enable failure
      phy: qualcomm: qcom-uniphy-pcie-usb3-28lp: Add support for USB3 PHY on IPQ5018
      arm64: dts: qcom: ipq5018: Add USB Super-Speed PHY node
      dt-bindings: usb: qcom,snps-dwc3: Add clocks for USB3 on Qualcomm IPQ5018
      arm64: dts: qcom: ipq5018: Add clocks required for USB3 support
      arm64: dts: qcom: ipq5018: Add Super-Speed UNIPHY to USB node
      arm64: dts: qcom: ipq5018-rdp432-c2: Enable USB Super-Speed PHY

 .../bindings/phy/qcom,ipq5332-uniphy-pcie-phy.yaml |  44 +-
 .../devicetree/bindings/usb/qcom,snps-dwc3.yaml    |  21 +-
 arch/arm64/boot/dts/qcom/ipq5018-rdp432-c2.dts     |  14 +
 arch/arm64/boot/dts/qcom/ipq5018.dtsi              |  33 +-
 drivers/phy/qualcomm/Kconfig                       |  24 +-
 drivers/phy/qualcomm/Makefile                      |   2 +-
 drivers/phy/qualcomm/phy-qcom-uniphy-pcie-28lp.c   | 331 ---------------
 .../phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c  | 457 +++++++++++++++++++++
 8 files changed, 570 insertions(+), 356 deletions(-)
---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
change-id: 20260803-ipq5018-usb3-4b289b1ed16e

Best regards,
-- 
George Moussalem <george.moussalem@outlook.com>


