import Mathlib
theorem collapse (w : ℂ) (h0 : w ≠ 0) (h1 : 1 + w ≠ 0) :
    3/2 - 2*w + w^2/2 + (1-w)^3*(1+2*w)/(4*w*(1+w))
      = (1-w)*(1+6*w+w^2)/(4*w*(1+w)) := by
  have e : 3/2 - 2*w + w^2/2 = (3/2 - 2*w + w^2/2)*(4*w*(1+w))/(4*w*(1+w)) := by
    rw [mul_div_assoc, div_self (by simp [h0, h1]), mul_one]
  rw [e, ← add_div]; congr 1; ring
theorem tip_imaginary (x y : ℝ) (h : x*x + y*y = 1) :
    x*(1-(x*x-y*y)) - y*(2*x*y) = 0 := by linear_combination (-x) * h
/-- numerator of w/(2(1-w^2)), real part, for w = x+iy on the unit circle -/
theorem tip_re (w : ℂ) (h : w.re*w.re + w.im*w.im = 1) :
    (w * (starRingEnd ℂ) (1 - w*w)).re = 0 := by
  simp only [Complex.mul_re, Complex.conj_re, Complex.conj_im, Complex.sub_re, Complex.sub_im, Complex.one_re, Complex.one_im, Complex.mul_im]
  linear_combination (-w.re) * h
theorem theta_exists : ∃ a ∈ Set.Ioo (Real.pi/4) (Real.pi/2),
    2*a*Real.cos a = Real.sin a * (1 + Real.cos a ^2) := by
  have hc : ContinuousOn (fun a : ℝ => Real.sin a * (1 + Real.cos a ^2) - 2*a*Real.cos a)
      (Set.Icc (Real.pi/4) (Real.pi/2)) := by fun_prop
  have hpi : 3 < Real.pi := Real.pi_gt_three
  have hp2 := Real.pi_lt_d2
  have lo : Real.sin (Real.pi/4) * (1 + Real.cos (Real.pi/4)^2) - 2*(Real.pi/4)*Real.cos (Real.pi/4) < 0 := by
    rw [Real.sin_pi_div_four, Real.cos_pi_div_four]
    have s : (0:ℝ) < Real.sqrt 2 := by positivity
    have q : Real.sqrt 2 ^2 = 2 := Real.sq_sqrt (by norm_num)
    have : (Real.sqrt 2/2)^2 = 1/2 := by rw [div_pow, q]; norm_num
    rw [this]; nlinarith
  have hi : 0 < Real.sin (Real.pi/2) * (1 + Real.cos (Real.pi/2)^2) - 2*(Real.pi/2)*Real.cos (Real.pi/2) := by simp
  obtain ⟨a, ha, he⟩ := intermediate_value_Ioo (by linarith : Real.pi/4 ≤ Real.pi/2) hc ⟨lo, hi⟩
  exact ⟨a, ha, by have := he; simp only [] at this; linarith⟩

/-- The tip in closed form: w = exp(-it) gives w/(2(1-w^2)) = -i/(4 sin t). -/
theorem tip_closed_form (t : ℝ) (hs : Real.sin t ≠ 0) :
    let w : ℂ := ⟨Real.cos t, -Real.sin t⟩
    w * (4 * (Real.sin t : ℂ)) = -Complex.I * (2 * (1 - w * w)) := by
  intro w
  have h := Real.sin_sq_add_cos_sq t
  apply Complex.ext <;>
    simp [w, Complex.mul_re, Complex.mul_im, -Complex.ofReal_sin, -Complex.ofReal_cos]
  · ring
  · linear_combination 2 * h

#print axioms collapse
#print axioms tip_re
#print axioms theta_exists
#print axioms tip_closed_form
