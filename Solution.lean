/-
Copyright 2026 Eonwoo Yoo.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/
module

public import Green19Corners.Defs
public import Green19Corners.Proof

@[expose] public section

namespace Green19

/-- Resolution of Ben Green's Open Problem 19 (Fox–Sah–Sawhney 2020; Mandache 2021):
$C = 4$. -/
theorem green_19 : C = 4 :=
  Green19Proof.green_19_proof

/-- Lower bound $C \ge 3.13$ (Mandache 2021). -/
theorem green_19.lower : C >= 3.13 :=
  Green19Proof.green_19_lower_proof

/-- Upper bound $C \le 4$ (Mandache 2021). -/
theorem green_19.upper : C <= 4 :=
  Green19Proof.green_19_upper_proof

end Green19
